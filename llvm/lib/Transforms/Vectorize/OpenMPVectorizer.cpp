//===- OpenMPVectorizer.cpp - OpenMP loop vectorization -------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#include "llvm/Transforms/Vectorize/OpenMPVectorizer.h"
#include "VectorizeOptions.h"
#include "llvm/ADT/ArrayRef.h"
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/MapVector.h"
#include "llvm/ADT/STLExtras.h"
#include "llvm/ADT/STLFunctionalExtras.h"
#include "llvm/ADT/SmallPtrSet.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/ADT/StringRef.h"
#include "llvm/Analysis/TargetTransformInfo.h"
#include "llvm/Frontend/OpenMP/OMPIRUtils.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/DebugLoc.h"
#include "llvm/IR/DerivedTypes.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/InstIterator.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/Metadata.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/VectorTypeUtils.h"
#include "llvm/Support/Casting.h"
#include "llvm/Support/Debug.h"
#include "llvm/Support/MathExtras.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Transforms/Utils/Cloning.h"
#include "llvm/Transforms/Utils/Local.h"
#include "llvm/Transforms/Utils/MetadataUtils.h"
#include <cassert>
#include <string>

using namespace llvm;

#define DEBUG_TYPE "openmp-vectorize"

namespace {

/// A worksharing loop represented by an OpenMP runtime call.
/// The underlying call must remain in the IR while this object is used.
class WorksharingLoop {
  CallInst &Call;

  explicit WorksharingLoop(CallInst &Call) : Call(Call) {}

  // Worksharing calls group their hints in !omp.loop. Every operand is
  // a hint; there is no self-reference. Read it afresh on every query.
  ArrayRef<MDOperand> getHintOperands() const {
    MDNode *Hints = Call.getMetadata("omp.loop");
    if (!Hints)
      return {};
    return Hints->operands();
  }

  // Markers have no arguments. Check every occurrence so a valid marker cannot
  // hide a malformed duplicate later in the list.
  bool hasMarkerHint(StringRef MarkerName) const {
    bool Found = false;
    for (const MDOperand &Op : getHintOperands()) {
      const Metadata *MD = Op.get();
      const auto *Node = dyn_cast_or_null<MDNode>(MD);
      if (Node) {
        if (Node->getNumOperands() == 0)
          continue;
        MD = Node->getOperand(0).get();
      }
      const auto *Name = dyn_cast_or_null<MDString>(MD);
      if (!Name || Name->getString() != MarkerName)
        continue;
      assert((!Node || Node->getNumOperands() == 1) &&
             "OpenMP loop marker must not have arguments");
      Found = true;
    }
    return Found;
  }

public:
  /// Invoke \p Callback for each recognized worksharing loop in \p F.
  static void foreach(Function &F,
                      function_ref<void(WorksharingLoop)> Callback) {
    for (Instruction &I : instructions(F)) {
      auto *Call = dyn_cast<CallInst>(&I);
      if (!Call || Call->hasOperandBundles())
        continue;
      Function *Callee = Call->getCalledFunction();
      if (!Callee)
        continue;
      StringRef Name = Callee->getName();
      bool Is32Bit = is_contained({"__kmpc_distribute_for_static_loop_4",
                                   "__kmpc_distribute_for_static_loop_4u"},
                                  Name);
      if (!Is32Bit && !is_contained({"__kmpc_distribute_for_static_loop_8",
                                     "__kmpc_distribute_for_static_loop_8u"},
                                    Name))
        continue;

      // Recognize the runtime signature without constructing a cache that
      // annotates declarations elsewhere in the module.
      LLVMContext &Ctx = F.getContext();
      Type *PtrTy = PointerType::getUnqual(Ctx);
      Type *IVTy = Is32Bit ? Type::getInt32Ty(Ctx) : Type::getInt64Ty(Ctx);
      FunctionType *RuntimeTy = FunctionType::get(
          Type::getVoidTy(Ctx),
          {PtrTy, PtrTy, PtrTy, IVTy, IVTy, IVTy, IVTy, Type::getInt8Ty(Ctx)},
          /*isVarArg=*/false);
      if (Callee->getFunctionType() == RuntimeTy)
        Callback(WorksharingLoop(*Call));
    }
  }

  CallInst &getCall() const { return Call; }

  /// Return the outlined loop body, or null if the callback is indirect.
  Function *getCallback() const {
    return dyn_cast<Function>(Call.getArgOperand(1)->stripPointerCasts());
  }

  /// Return the distribute schedule's chunk size (zero selects the default).
  Value *getBlockChunk() const { return Call.getArgOperand(5); }

  /// Return the worksharing schedule's chunk size (zero selects the default).
  Value *getThreadChunk() const { return Call.getArgOperand(6); }

  /// Whether the worksharing schedule is marked redistributable.
  bool isScheduleRedistributable() const {
    return hasMarkerHint("omp.loop.schedule.redistributable");
  }

  /// Whether the distribute schedule is marked redistributable.
  bool isDistScheduleRedistributable() const {
    return hasMarkerHint("omp.loop.dist_schedule.redistributable");
  }

  /// Whether a previous transformation marked this worksharing loop vectorized.
  bool isAlreadyVectorized() const {
    return hasMarkerHint("omp.loop.isvectorized");
  }

  /// Return the call's debug location, or the module name if unavailable.
  std::string getLocStr() const {
    std::string Result;
    raw_string_ostream OS(Result);
    if (const DebugLoc Loc = Call.getDebugLoc())
      Loc.print(OS);
    else
      OS << Call.getModule()->getModuleIdentifier();
    return Result;
  }
};


bool canVectorizeMemory(const Instruction &I) {
  return true;
}

bool canVectorizeInstruction(const Instruction &I) {
  return true;
}

bool canVectorizeCallback(const Function &Callback) {
  if (Callback.hasFnAttribute(Attribute::NoImplicitFloat))
    // TODO: emit remark
    return false;

  // TODO: Support callbacks with additional blocks by analyzing their control
  // flow and if-converting conditional execution where needed.
  if (Callback.size() != 1) {
    LLVM_DEBUG(dbgs() << "OpenMPVectorizer: Expected exactly one callback block, "
                      << "but found " << Callback.size() << ".\n");
    return false;
  }

  if (!isa<ReturnInst>(Callback.getEntryBlock().getTerminator())) {
    LLVM_DEBUG(dbgs() << "OpenMPVectorizer: Expected callback block to end in "
                      << "a return instruction.\n");
    return false;
  }

  for (const Instruction &I : Callback.front()) {
    if (canVectorizeInstruction(I)) continue;
    LLVM_DEBUG(dbgs() << "OpenMPVectorizer: Can't vectorize the instructions\n");
    return false;
  }
  for (const Instruction &I : Callback.front()) {
    if (canVectorizeMemory(I)) continue;
    LLVM_DEBUG(dbgs() << "OpenMPVectorizer: Can't vectorize due to memory conflicts\n");
    return false;
  }

  return true;
}

// Legality analysis
bool canVectorizeLoop(const WorksharingLoop &L) {
  // TODO: for now we only support very simple `distribute parallel for` loops
  if (!L.isScheduleRedistributable() || !L.isDistScheduleRedistributable())
    return false;

  // We expect the frontend to emit both redistributable markers only for the
  // simple form of the pragma, where both chunk sizes are constant zero (the
  // defaults). Check this explicitly before relying on that expectation.
  const auto *BlockChunk = dyn_cast<ConstantInt>(L.getBlockChunk());
  const auto *ThreadChunk = dyn_cast<ConstantInt>(L.getThreadChunk());
  if (!BlockChunk || !BlockChunk->isZero() || !ThreadChunk ||
      !ThreadChunk->isZero())
    return false;

  Function *Callback = L.getCallback();
  if (!Callback || Callback->isDeclaration()) {
    LLVM_DEBUG(dbgs() << "OpenMPVectorizer: Callback definition unavailable.\n");
    return false;
  }

  if (!canVectorizeCallback(*Callback))
    return false;

  LLVM_DEBUG(dbgs() << "OpenMPVectorizer: Loop passed legality checks!\n");
  return true;
}

bool canVectorizeFPMath() {
  // TODO: implement
  return true;
}

/// Select the largest fixed VF that fits the callback's element types and the
/// target's per-opcode limits.
/// TODO: Add profitability analysis; for now assume this VF is profitable.
static unsigned selectVectorizationFactor(const Function &Callback,
                                          const TargetTransformInfo &TTI) {
  // TODO: Consider scalable VFs and use vscale in the runtime iteration counts.
  unsigned RegisterBits =
      TTI.getRegisterBitWidth(TargetTransformInfo::RGK_FixedWidthVector)
          .getFixedValue();
  unsigned VF = RegisterBits;
  bool HasElementType = false;
  for (const Instruction &I : Callback.front()) {
    Type *Ty = I.getType();
    if (const auto *SI = dyn_cast<StoreInst>(&I))
      Ty = SI->getValueOperand()->getType();
    // Address calculations and casts do not determine the data element width,
    // just as induction updates do not determine LoopVectorize's VF.
    // TODO: Track uniform and address-only instructions when collecting element
    // types, and support callbacks whose only data element types are pointers.
    if (isa<GetElementPtrInst, CastInst, CmpInst>(I) ||
        (!Ty->isIntOrIntVectorTy() && !Ty->isFPOrFPVectorTy()))
      continue;
    HasElementType = true;
    unsigned Bits = Ty->getScalarSizeInBits();
    VF = std::min(VF, RegisterBits / Bits);
    if (unsigned MaxVF = TTI.getMaximumVF(Bits, I.getOpcode()))
      VF = std::min(VF, MaxVF);
  }
  return HasElementType ? llvm::bit_floor(VF) : 1;
}

/// This is a code-generation restriction, independent of the (still incomplete)
/// legality analysis above. Do not change the IR unless every instruction has a
/// widening implementation.
static bool canWidenCallback(const Function &F, Type *IVTy, Type *ArgTy) {
  if (F.isVarArg() || !F.getReturnType()->isVoidTy() || F.arg_size() != 2 ||
      F.getArg(0)->getType() != IVTy || F.getArg(1)->getType() != ArgTy)
    return false;
  // TODO: Add recipes for calls/intrinsics and scalarization of instructions
  // that cannot be widened. Until then leave such callbacks unchanged.
  for (const Instruction &I : F.front()) {
    if (isa<ReturnInst>(I))
      continue;
    if (!I.getType()->isVoidTy() &&
        !VectorType::isValidElementType(I.getType()))
      return false;
    if (const auto *LI = dyn_cast<LoadInst>(&I)) {
      if (LI->isSimple())
        continue;
    } else if (const auto *SI = dyn_cast<StoreInst>(&I)) {
      if (SI->isSimple() &&
          VectorType::isValidElementType(SI->getValueOperand()->getType()))
        continue;
    } else if (isa<BinaryOperator, UnaryOperator, CastInst, CmpInst, SelectInst,
                   GetElementPtrInst, FreezeInst>(I)) {
      if (none_of(I.operands(),
                  [](const Use &Op) { return Op->getType()->isVectorTy(); }))
        continue;
    }
    return false;
  }
  return true;
}

/// Widen a straight-line callback, retaining uniform capture/address loads as
/// scalars. Nonconsecutive memory accesses use gathers/scatters; uniform stores
/// are scalarized in lane order.
static Function *widenCallback(Function &F, unsigned VF) {
  ValueToValueMapTy CloneMap;
  Function *Wide = CloneFunction(&F, CloneMap);
  Wide->setName(F.getName() + ".omp.vector");
  Wide->setLinkage(GlobalValue::InternalLinkage);
  Wide->setComdat(nullptr);
  Wide->setDLLStorageClass(GlobalValue::DefaultStorageClass);
  // The new index counts vectors, so scalar index parameter attributes (e.g.
  // range) no longer describe its contract.
  Wide->removeParamAttr(0, Attribute::Range);
  BasicBlock &Body = Wide->front();
  SmallVector<Instruction *> ScalarInsts;
  for (Instruction &I : Body)
    ScalarInsts.push_back(&I);
  IRBuilder<> Builder(Body.begin());
  Builder.SetCurrentDebugLocation(DebugLoc());
  auto *Index = Wide->getArg(0);
  Value *Base = Builder.CreateMul(Index, ConstantInt::get(Index->getType(), VF),
                                  "omp.vector.base");
  Value *Offsets = Builder.CreateStepVector(toVectorTy(Index->getType(), VF));
  DenseMap<Value *, Value *> Values;
  Values[Index] = Builder.CreateAdd(Builder.CreateVectorSplat(VF, Base), Offsets,
                                     "omp.indices");
  auto Mapped = [&](Value *V) {
    return Values.lookup(V) ? Values.lookup(V) : V;
  };
  auto Vector = [&](Value *V) {
    Value *New = Mapped(V);
    return New->getType()->isVectorTy() ? New
                                        : Builder.CreateVectorSplat(VF, New);
  };

  // A consecutive vector load/store accesses VF adjacent elements starting at
  // lane zero (g * VF); it does not need a vector of addresses. Cache scalar
  // GEPs and casts for that lane, while retaining vector values for gathers,
  // scatters, and other per-lane uses of the same address or index.
  // Uniform stores also use scalar lanes: materialize an index as g * VF +
  // Lane rather than building a vector index just to extract it again. Keep
  // every store in lane order; proving that only the last store is needed is
  // left to subsequent dead-store elimination.
  SmallVector<DenseMap<Value *, Value *>> ScalarLanes(VF);
  ScalarLanes[0][Index] = Base;
  auto ScalarLane = [&](auto &&Self, Value *V, unsigned Lane) -> Value * {
    if (Value *Scalar = ScalarLanes[Lane].lookup(V))
      return Scalar;
    Value *WideV = Mapped(V);
    if (!WideV->getType()->isVectorTy())
      return WideV;
    Value *Scalar;
    if (V == Index) {
      Scalar = Builder.CreateAdd(Base, ConstantInt::get(Index->getType(), Lane),
                                 "omp.scalar.index");
    } else if (auto *GEP = dyn_cast<GetElementPtrInst>(V)) {
      SmallVector<Value *> Indices;
      for (Value *Idx : GEP->indices())
        Indices.push_back(Self(Self, Idx, Lane));
      Scalar = Builder.CreateGEP(
          GEP->getSourceElementType(), Self(Self, GEP->getPointerOperand(), Lane),
          Indices, GEP->getName() + ".lane" + Twine(Lane), GEP->getNoWrapFlags());
    } else if (auto *CI = dyn_cast<CastInst>(V)) {
      Scalar = Builder.CreateCast(
          CI->getOpcode(), Self(Self, CI->getOperand(0), Lane), CI->getType(),
          CI->getName() + ".lane" + Twine(Lane));
      if (auto *ScalarI = dyn_cast<Instruction>(Scalar))
        ScalarI->copyIRFlags(CI);
    } else {
      Scalar = Builder.CreateExtractElement(WideV, Lane);
    }
    ScalarLanes[Lane][V] = Scalar;
    return Scalar;
  };

  // Track the simple unit-stride indices used by consecutive accesses. Other
  // addressing expressions remain valid through gathers/scatters.
  // TODO: Use ScalarEvolution, as LoopVectorize does, to recognize general
  // consecutive accesses and reverse/interleaved access patterns.
  SmallPtrSet<Value *, 8> UnitStride{Index};
  const DataLayout &DL = F.getDataLayout();
  auto IsConsecutive = [&](Value *Ptr, Type *ElementTy) {
    auto *GEP = dyn_cast<GetElementPtrInst>(Ptr);
    if (!GEP || Mapped(GEP->getPointerOperand())->getType()->isVectorTy())
      return false;
    unsigned Bits = DL.getIndexTypeSizeInBits(GEP->getType());
    SmallMapVector<Value *, APInt, 4> Terms;
    APInt Offset(Bits, 0);
    if (!GEP->collectOffset(DL, Bits, Terms, Offset))
      return false;
    APInt Stride(Bits, 0);
    for (auto &[V, Scale] : Terms) {
      if (UnitStride.contains(V))
        Stride += Scale;
      else if (Mapped(V)->getType()->isVectorTy())
        return false;
    }
    return DL.getTypeSizeInBits(ElementTy) ==
               DL.getTypeStoreSizeInBits(ElementTy) &&
           Stride == DL.getTypeStoreSize(ElementTy).getFixedValue();
  };

  for (Instruction *I : ScalarInsts) {
    if (isa<ReturnInst>(I))
      continue;
    Builder.SetCurrentDebugLocation(I->getDebugLoc());
    bool Varying = any_of(I->operands(), [&](Value *V) {
      return Mapped(V)->getType()->isVectorTy();
    });
    Value *New = nullptr;
    if (auto *SI = dyn_cast<StoreInst>(I)) {
      Value *Ptr = Mapped(SI->getPointerOperand());
      Value *Val = Vector(SI->getValueOperand());
      if (!Ptr->getType()->isVectorTy()) {
        for (unsigned Lane = 0; Lane != VF; ++Lane)
          propagateMetadataForVectorization(
              Builder.CreateAlignedStore(
                  ScalarLane(ScalarLane, SI->getValueOperand(), Lane), Ptr,
                  SI->getAlign()),
              {SI});
      } else if (IsConsecutive(SI->getPointerOperand(),
                               SI->getValueOperand()->getType())) {
        New = Builder.CreateAlignedStore(
            Val, ScalarLane(ScalarLane, SI->getPointerOperand(), 0),
            SI->getAlign());
      } else {
        New = Builder.CreateMaskedScatter(Val, Ptr, SI->getAlign());
      }
    } else if (!Varying) {
      // TODO: Refine uniformity using memory analysis. As with the widening
      // itself, broadcasting these loads relies on the legality checks proving
      // the absence of loop-carried memory dependences.
      auto *Copy = I->clone();
      for (Use &Op : Copy->operands())
        Op.set(Mapped(Op.get()));
      New = Builder.Insert(Copy, I->getName());
    } else if (auto *LI = dyn_cast<LoadInst>(I)) {
      Type *Ty = toVectorTy(LI->getType(), VF);
      Value *Ptr = Mapped(LI->getPointerOperand());
      if (IsConsecutive(LI->getPointerOperand(), LI->getType()))
        New = Builder.CreateAlignedLoad(
            Ty, ScalarLane(ScalarLane, LI->getPointerOperand(), 0), LI->getAlign());
      else
        New = Builder.CreateMaskedGather(Ty, Ptr, LI->getAlign());
    } else if (auto *GEP = dyn_cast<GetElementPtrInst>(I)) {
      SmallVector<Value *> Indices;
      for (Value *Idx : GEP->indices())
        Indices.push_back(Mapped(Idx));
      New = Builder.CreateGEP(GEP->getSourceElementType(),
                              Mapped(GEP->getPointerOperand()), Indices,
                              I->getName(), GEP->getNoWrapFlags());
    } else if (auto *CI = dyn_cast<CastInst>(I)) {
      New = Builder.CreateCast(CI->getOpcode(), Vector(CI->getOperand(0)),
                               toVectorTy(CI->getType(), VF));
      if (isa<SExtInst, ZExtInst>(CI) && CI->getOperand(0) == Index)
        UnitStride.insert(CI);
    } else if (auto *CI = dyn_cast<CmpInst>(I)) {
      New = Builder.CreateCmp(CI->getPredicate(), Vector(CI->getOperand(0)),
                              Vector(CI->getOperand(1)));
    } else if (auto *SI = dyn_cast<SelectInst>(I)) {
      New = Builder.CreateSelect(Mapped(SI->getCondition()),
                                 Vector(SI->getTrueValue()),
                                 Vector(SI->getFalseValue()));
    } else if (isa<FreezeInst>(I)) {
      New = Builder.CreateFreeze(Vector(I->getOperand(0)));
    } else {
      assert((isa<UnaryOperator, BinaryOperator>(I)) && "Unexpected instruction");
      SmallVector<Value *, 2> Ops;
      for (Value *Op : I->operand_values())
        Ops.push_back(Vector(Op));
      New = Builder.CreateNAryOp(I->getOpcode(), Ops);
    }
    if (auto *NewI = dyn_cast_or_null<Instruction>(New)) {
      NewI->copyIRFlags(I);
      propagateMetadataForVectorization(NewI, {I});
    }
    if (!I->getType()->isVoidTy())
      Values[I] = New;
  }
  // Remove the cloned scalar body after all its operands have been mapped.
  for (Instruction *I : reverse(ScalarInsts))
    if (!isa<ReturnInst>(I))
      I->eraseFromParent();
  // Discard vector address/index calculations used only by consecutive accesses.
  for (Instruction &I : make_early_inc_range(reverse(Body)))
    if (isInstructionTriviallyDead(&I))
      I.eraseFromParent();
  return Wide;
}

static void markVectorized(CallInst &Call) {
  SmallVector<Metadata *> Hints;
  if (MDNode *Old = Call.getMetadata("omp.loop"))
    for (const MDOperand &Op : Old->operands())
      Hints.push_back(Op.get());
  Hints.push_back(
      MDNode::get(Call.getContext(),
                  MDString::get(Call.getContext(), "omp.loop.isvectorized")));
  Call.setMetadata("omp.loop", MDNode::get(Call.getContext(), Hints));
}

/// Vectorize full groups, then distribute the remaining scalar iterations with
/// a second worksharing call. Its context supplies the offset missing from the
/// runtime's zero-based callback interface.
static bool vectorizeLoop(const WorksharingLoop &L,
                          const TargetTransformInfo &TTI) {
  CallInst &Call = L.getCall();
  Function &Callback = *L.getCallback();
  Value *TripCount = Call.getArgOperand(3);
  Type *IVTy = TripCount->getType();
  Value *Args = Call.getArgOperand(2);
  if (Call.isMustTailCall() ||
      !canWidenCallback(Callback, IVTy, Args->getType()))
    return false;
  unsigned VF = selectVectorizationFactor(Callback, TTI);
  if (VF < 2)
    return false;
  LLVM_DEBUG(dbgs() << "OpenMPVectorizer: Vectorizing with VF=" << VF << '\n');

  Function *Wide = widenCallback(Callback, VF);
  IRBuilder<> Builder(&Call);
  Value *Factor = ConstantInt::get(IVTy, VF);
  Value *VectorCount =
      Builder.CreateUDiv(TripCount, Factor, "omp.vector.count");
  Value *Remainder = Builder.CreateURem(TripCount, Factor, "omp.scalar.count");
  Call.setArgOperand(1, Builder.CreatePointerBitCastOrAddrSpaceCast(
                            Wide, Call.getArgOperand(1)->getType()));
  Call.setArgOperand(3, VectorCount);
  Call.setArgOperand(5, Call.getArgOperand(4));
  Call.setArgOperand(6, ConstantInt::get(IVTy, 1));
  // Let the runtime iterate using the explicitly supplied thread count.
  Call.setArgOperand(7, Builder.getInt8(0));
  // A remainder call follows, and its context lives in this function's stack.
  Call.setTailCallKind(CallInst::TCK_None);
  for (unsigned Arg : {3, 5, 6, 7})
    Call.removeParamAttr(Arg, Attribute::Range);
  markVectorized(Call);
  if (auto *C = dyn_cast<ConstantInt>(Remainder); C && C->isZero())
    return true;

  auto *ContextTy = StructType::get(Args->getType(), IVTy);
  Function *Tail =
      Function::Create(Callback.getFunctionType(), GlobalValue::InternalLinkage,
                       Callback.getAddressSpace(),
                       Callback.getName() + ".omp.scalar", Call.getModule());
  Tail->setCallingConv(Callback.getCallingConv());
  Tail->setAttributes(AttributeList::get(
      Callback.getContext(), Callback.getAttributes().getFnAttrs(), {}, {}));
  // Accesses through the loaded capture pointer are no longer argmem accesses
  // relative to this wrapper's context parameter.
  Tail->removeFnAttr(Attribute::Memory);
  IRBuilder<> TailBuilder(BasicBlock::Create(Call.getContext(), "entry", Tail));
  Value *TailArgs = TailBuilder.CreateLoad(
      Args->getType(),
      TailBuilder.CreateStructGEP(ContextTy, Tail->getArg(1), 0));
  Value *Offset = TailBuilder.CreateLoad(
      IVTy, TailBuilder.CreateStructGEP(ContextTy, Tail->getArg(1), 1));
  auto *BodyCall = TailBuilder.CreateCall(
      &Callback, {TailBuilder.CreateAdd(Tail->getArg(0), Offset), TailArgs});
  BodyCall->setCallingConv(Callback.getCallingConv());
  BodyCall->setAttributes(Callback.getAttributes());
  TailBuilder.CreateRetVoid();

  IRBuilder<> AllocaBuilder(
      &*Call.getFunction()->getEntryBlock().getFirstInsertionPt());
  AllocaInst *Context =
      AllocaBuilder.CreateAlloca(ContextTy, nullptr, "omp.scalar.args");
  Builder.SetInsertPoint(Call.getNextNode());
  Builder.CreateStore(Args, Builder.CreateStructGEP(ContextTy, Context, 0));
  Builder.CreateStore(
      Builder.CreateMul(VectorCount, Factor, "omp.scalar.offset"),
      Builder.CreateStructGEP(ContextTy, Context, 1));
  auto *ScalarCall = cast<CallInst>(Call.clone());
  ScalarCall->setArgOperand(1, Builder.CreatePointerBitCastOrAddrSpaceCast(
                                   Tail, Call.getArgOperand(1)->getType()));
  ScalarCall->setArgOperand(
      2, Builder.CreatePointerBitCastOrAddrSpaceCast(Context, Args->getType()));
  ScalarCall->setArgOperand(3, Remainder);
  // The context has its own alignment and size, unlike the original captures.
  ScalarCall->setAttributes(
      ScalarCall->getAttributes().removeParamAttributes(Call.getContext(), 2));
  Builder.Insert(ScalarCall);
  return true;
}

bool processLoop(const WorksharingLoop &L, FunctionAnalysisManager &FAM) {
  LLVM_DEBUG(dbgs() << "OpenMPVectorizer: Checking worksharing loop in '"
                    << L.getCall().getFunction()->getName() << "' using '"
                    << L.getCall().getCalledFunction()->getName() << "' from "
                    << L.getLocStr() << "\n");
  LLVM_DEBUG(dbgs() << "OpenMPVectorizer: Hints: schedule-redistributable="
                    << L.isScheduleRedistributable()
                    << " dist-schedule-redistributable="
                    << L.isDistScheduleRedistributable()
                    << " already-vectorized=" << L.isAlreadyVectorized()
                    << '\n');

  // TODO: Emit optimization remarks for already-vectorized loops.
  if (L.isAlreadyVectorized()) {
    LLVM_DEBUG(dbgs() << "OpenMPVectorizer: Not vectorizing: already"
                      << " vectorized.\n");
    return false;
  }

  if (!canVectorizeLoop(L)) {
    LLVM_DEBUG(dbgs() << "OpenMPVectorizer: Not vectorizing: Cannot prove legality.\n");
    return false;
  }

  if (!canVectorizeFPMath()) {
    LLVM_DEBUG(dbgs() << "OpenMPVectorizer: loop not vectorized: cannot prove "
                      << "it is safe to reorder floating-point operations.\n");
    return false;
  }

  return vectorizeLoop(L, FAM.getResult<TargetIRAnalysis>(*L.getCallback()));
}

} // namespace

PreservedAnalyses OpenMPVectorizerPass::run(Module &M,
                                            ModuleAnalysisManager &AM) {
  if (!getVectorizeOptions(M.getContext()).vectorize_openmp)
    return PreservedAnalyses::all();

  if (!omp::containsOpenMP(M) || !omp::isOpenMPDevice(M))
    return PreservedAnalyses::all();

  auto &FAM = AM.getResult<FunctionAnalysisManagerModuleProxy>(M).getManager();

  // Collect candidates before processing can add vectorized callback functions
  // to the module. New functions are not candidates in this invocation.
  const SmallVector<WorksharingLoop, 8> Loops = [&M, &FAM] {
    SmallVector<WorksharingLoop, 8> Loops;
    for (Function &F : M) {
      if (F.isDeclaration())
        continue;

      const TargetTransformInfo &TTI = FAM.getResult<TargetIRAnalysis>(F);
      // TODO: implement interleaving
      if (!TTI.getNumberOfRegisters(
              TTI.getRegisterClassForType(/*Vector=*/true)))
        continue;

      WorksharingLoop::foreach(F,
                               [&](WorksharingLoop L) { Loops.push_back(L); });
    }
    return Loops;
  }();

  bool Changed = false;
  for (const WorksharingLoop &L : Loops)
    // TODO: verify correct transformation after each loop if it changed the IR
    Changed |= processLoop(L, FAM);

  return Changed ? PreservedAnalyses::none() : PreservedAnalyses::all();
}

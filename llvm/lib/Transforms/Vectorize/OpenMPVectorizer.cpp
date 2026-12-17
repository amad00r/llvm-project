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
#include "llvm/ADT/STLExtras.h"
#include "llvm/ADT/STLFunctionalExtras.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/ADT/StringRef.h"
#include "llvm/Analysis/TargetTransformInfo.h"
#include "llvm/Frontend/OpenMP/OMPIRUtils.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/DebugLoc.h"
#include "llvm/IR/DerivedTypes.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/InstIterator.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/Metadata.h"
#include "llvm/IR/Module.h"
#include "llvm/Support/Casting.h"
#include "llvm/Support/Debug.h"
#include "llvm/Support/raw_ostream.h"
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

bool processLoop(const WorksharingLoop &L) {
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

  // TODO: Analyze and vectorize the outlined worksharing loop body.
  return false;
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
    Changed |= processLoop(L);

  return Changed ? PreservedAnalyses::none() : PreservedAnalyses::all();
}

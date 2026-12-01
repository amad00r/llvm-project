; ModuleID = '/var/tmp/moyasarda1/bug60602-1ff6ec.bc'
source_filename = "clang/test/OpenMP/bug60602.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.ident_t = type { i32, i32, i32, i32, ptr }
%struct.DynamicEnvironmentTy = type { i16 }
%struct.KernelEnvironmentTy = type { %struct.ConfigurationEnvironmentTy, ptr, ptr }
%struct.ConfigurationEnvironmentTy = type { i8, i8, i8, i32, i32, i32, i32, i32 }
%struct.__tgt_offload_entry = type { i64, i16, i16, i32, ptr, ptr, i64, i64, ptr }
%struct.__tgt_kernel_arguments = type { i32, i32, ptr, ptr, ptr, ptr, ptr, ptr, i64, i64, [3 x i32], [3 x i32], i32 }

@0 = private unnamed_addr constant [23 x i8] c";unknown;unknown;0;0;;\00", align 1
@1 = private unnamed_addr constant %struct.ident_t { i32 0, i32 2, i32 0, i32 22, ptr @0 }, align 8
@__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9_dynamic_environment = weak_odr protected global %struct.DynamicEnvironmentTy zeroinitializer
@__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9_kernel_environment = weak_odr protected local_unnamed_addr constant %struct.KernelEnvironmentTy { %struct.ConfigurationEnvironmentTy { i8 1, i8 1, i8 1, i32 1, i32 -1, i32 1, i32 1, i32 0 }, ptr @1, ptr @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9_dynamic_environment }
@2 = private unnamed_addr constant %struct.ident_t { i32 0, i32 514, i32 0, i32 22, ptr @0 }, align 8
@.__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9.region_id = weak constant i8 0
@__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13_dynamic_environment = weak_odr protected global %struct.DynamicEnvironmentTy zeroinitializer
@__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13_kernel_environment = weak_odr protected local_unnamed_addr constant %struct.KernelEnvironmentTy { %struct.ConfigurationEnvironmentTy { i8 1, i8 1, i8 1, i32 1, i32 -1, i32 0, i32 0, i32 0 }, ptr @1, ptr @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13_dynamic_environment }
@3 = private unnamed_addr constant %struct.ident_t { i32 0, i32 2050, i32 0, i32 22, ptr @0 }, align 8
@.__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13.region_id = weak constant i8 0
@.offload_sizes.1 = private unnamed_addr constant [6 x i64] [i64 4, i64 0, i64 8, i64 0, i64 8, i64 0]
@.offload_maptypes.2 = private unnamed_addr constant [6 x i64] [i64 800, i64 35, i64 16384, i64 35, i64 16384, i64 288]
@.offloading.entry_name = internal unnamed_addr constant [60 x i8] c"__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9\00", section ".llvm.rodata.offloading", align 1
@.offloading.entry.__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9 = weak local_unnamed_addr constant %struct.__tgt_offload_entry { i64 0, i16 1, i16 1, i32 0, ptr @.__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9.region_id, ptr @.offloading.entry_name, i64 0, i64 0, ptr null }, section "llvm_offload_entries", align 8
@.offloading.entry_name.3 = internal unnamed_addr constant [61 x i8] c"__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13\00", section ".llvm.rodata.offloading", align 1
@.offloading.entry.__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13 = weak local_unnamed_addr constant %struct.__tgt_offload_entry { i64 0, i16 1, i16 1, i32 0, ptr @.__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13.region_id, ptr @.offloading.entry_name.3, i64 0, i64 0, ptr null }, section "llvm_offload_entries", align 8
@llvm.embedded.object = private constant [31488 x i8] c"\10\FF\10\AD\03\00\00\00\00{\00\00\00\00\00\00(\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\01\00\00\00\00\00P\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00\B0\00\00\00\00\00\00\00Mz\00\00\00\00\00\00\9B\00\00\00\00\00\00\00\A7\00\00\00\00\00\00\00\07\00\00\00\00\00\00\00\A0\00\00\00\00\00\00\00\81\00\00\00\00\00\00\00\19\00\00\00\00\00\00\00\00powerpc64le-ibm-linux-gnu\00arch\00triple\00generic\00\00; ModuleID = 'clang/test/OpenMP/bug60602.cpp'\0Asource_filename = \22clang/test/OpenMP/bug60602.cpp\22\0Atarget datalayout = \22e-m:e-Fn32-i64:64-i128:128-n32:64-S128-v256:256:256-v512:512:512\22\0Atarget triple = \22powerpc64le-ibm-linux-gnu\22\0A\0A%struct.ident_t = type { i32, i32, i32, i32, ptr }\0A%struct.DynamicEnvironmentTy = type { i16 }\0A%struct.KernelEnvironmentTy = type { %struct.ConfigurationEnvironmentTy, ptr, ptr }\0A%struct.ConfigurationEnvironmentTy = type { i8, i8, i8, i32, i32, i32, i32, i32 }\0A%struct.__tgt_offload_entry = type { i64, i16, i16, i32, ptr, ptr, i64, i64, ptr }\0A\0A@0 = private unnamed_addr constant [23 x i8] c\22;unknown;unknown;0;0;;\\00\22, align 1\0A@1 = private unnamed_addr constant %struct.ident_t { i32 0, i32 2, i32 0, i32 22, ptr @0 }, align 8\0A@__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9_dynamic_environment = weak_odr protected global %struct.DynamicEnvironmentTy zeroinitializer\0A@__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9_kernel_environment = weak_odr protected local_unnamed_addr constant %struct.KernelEnvironmentTy { %struct.ConfigurationEnvironmentTy { i8 1, i8 1, i8 1, i32 1, i32 -1, i32 1, i32 1, i32 0 }, ptr @1, ptr @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9_dynamic_environment }\0A@2 = private unnamed_addr constant %struct.ident_t { i32 0, i32 514, i32 0, i32 22, ptr @0 }, align 8\0A@__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13_dynamic_environment = weak_odr protected global %struct.DynamicEnvironmentTy zeroinitializer\0A@__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13_kernel_environment = weak_odr protected local_unnamed_addr constant %struct.KernelEnvironmentTy { %struct.ConfigurationEnvironmentTy { i8 1, i8 1, i8 1, i32 1, i32 -1, i32 0, i32 0, i32 0 }, ptr @1, ptr @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13_dynamic_environment }\0A@3 = private unnamed_addr constant %struct.ident_t { i32 0, i32 2050, i32 0, i32 22, ptr @0 }, align 8\0A@.offloading.entry_name = internal unnamed_addr constant [60 x i8] c\22__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9\\00\22, section \22.llvm.rodata.offloading\22, align 1\0A@.offloading.entry.__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9 = weak local_unnamed_addr constant %struct.__tgt_offload_entry { i64 0, i16 1, i16 1, i32 0, ptr @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9, ptr @.offloading.entry_name, i64 0, i64 0, ptr null }, section \22llvm_offload_entries\22, align 8\0A@.offloading.entry_name.1 = internal unnamed_addr constant [61 x i8] c\22__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13\\00\22, section \22.llvm.rodata.offloading\22, align 1\0A@.offloading.entry.__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13 = weak local_unnamed_addr constant %struct.__tgt_offload_entry { i64 0, i16 1, i16 1, i32 0, ptr @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13, ptr @.offloading.entry_name.1, i64 0, i64 0, ptr null }, section \22llvm_offload_entries\22, align 8\0A\0A; Function Attrs: norecurse nounwind uwtable\0Adefine weak_odr protected void @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9(ptr noalias noundef %__context) #0 {\0Aentry:\0A  %0 = load ptr, ptr %__context, align 8\0A  %1 = load i32, ptr %0, align 8, !tbaa !16\0A  %2 = getelementptr inbounds nuw i8, ptr %__context, i64 8\0A  %a = load ptr, ptr %2, align 8\0A  %3 = getelementptr inbounds nuw i8, ptr %__context, i64 16\0A  %b = load ptr, ptr %3, align 8\0A  %N.casted.sroa.0.0.insert.ext = zext i32 %1 to i64\0A  %4 = load ptr, ptr %a, align 8, !tbaa !17\0A  %5 = load ptr, ptr %b, align 8, !tbaa !17\0A  tail call void (ptr, i32, ptr, ...) @__kmpc_fork_call(ptr nonnull @1, i32 3, ptr nonnull @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9.omp_outlined, i64 %N.casted.sroa.0.0.insert.ext, ptr %4, ptr %5)\0A  ret void\0A}\0A\0A; Function Attrs: alwaysinline norecurse nounwind uwtable\0Adefine internal void @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9.omp_outlined(ptr noalias nofree noundef readonly captures(none) %.global_tid., ptr noalias nofree readnone captures(none) %.bound_tid., i64 noundef %N, ptr nofree noundef writeonly captures(none) %a, ptr nofree noundef readonly captures(none) %b) #1 {\0Aentry:\0A  %a23 = ptrtoaddr ptr %a to i64\0A  %b22 = ptrtoaddr ptr %b to i64\0A  %.omp.lb = alloca i32, align 4\0A  %.omp.ub = alloca i32, align 4\0A  %.omp.stride = alloca i32, align 4\0A  %.omp.is_last = alloca i32, align 4\0A  %N.addr.sroa.0.0.extract.trunc = trunc i64 %N to i32\0A  %cmp = icmp sgt i32 %N.addr.sroa.0.0.extract.trunc, 0\0A  br i1 %cmp, label %omp.precond.then, label %omp.precond.end\0A\0Aomp.precond.then:                                 ; preds = %entry\0A  %sub2 = add nsw i32 %N.addr.sroa.0.0.extract.trunc, -1\0A  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.lb) #6\0A  store i32 0, ptr %.omp.lb, align 4, !tbaa !16\0A  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.ub) #6\0A  store i32 %sub2, ptr %.omp.ub, align 4, !tbaa !16\0A  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.stride) #6\0A  store i32 1, ptr %.omp.stride, align 4, !tbaa !16\0A  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.is_last) #6\0A  store i32 0, ptr %.omp.is_last, align 4, !tbaa !16\0A  %0 = load i32, ptr %.global_tid., align 4, !tbaa !16\0A  call void @__kmpc_for_static_init_4(ptr nonnull @2, i32 %0, i32 34, ptr nonnull %.omp.is_last, ptr nonnull %.omp.lb, ptr nonnull %.omp.ub, ptr nonnull %.omp.stride, i32 1, i32 1) #3\0A  %1 = load i32, ptr %.omp.ub, align 4, !tbaa !16\0A  %cond = call i32 @llvm.smin.i32(i32 %1, i32 %sub2)\0A  store i32 %cond, ptr %.omp.ub, align 4, !tbaa !16\0A  %2 = load i32, ptr %.omp.lb, align 4, !tbaa !16\0A  %cmp5.not16 = icmp sgt i32 %2, %cond\0A  br i1 %cmp5.not16, label %omp.loop.exit, label %iter.check\0A\0Aiter.check:                                       ; preds = %omp.precond.then\0A  %3 = sext i32 %2 to i64\0A  %4 = add nsw i32 %cond, 1\0A  %5 = sub i32 %cond, %2\0A  %6 = zext i32 %5 to i64\0A  %7 = add nuw nsw i64 %6, 1\0A  %min.iters.check = icmp ult i32 %5, 3\0A  %8 = sub i64 %b22, %a23\0A  %diff.check = icmp ugt i64 %8, -128\0A  %or.cond = or i1 %min.iters.check, %diff.check\0A  br i1 %or.cond, label %omp.inner.for.body.preheader, label %vector.main.loop.iter.check\0A\0Avector.main.loop.iter.check:                      ; preds = %iter.check\0A  %min.iters.check24 = icmp ult i32 %5, 31\0A  br i1 %min.iters.check24, label %vec.epilog.ph, label %vector.ph\0A\0Avector.ph:                                        ; preds = %vector.main.loop.iter.check\0A  %9 = and i64 %7, 28\0A  %n.vec = and i64 %7, 8589934560\0A  %10 = add nsw i64 %n.vec, %3\0A  br label %vector.body\0A\0Avector.body:                                      ; preds = %vector.ph, %vector.body\0A  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]\0A  %11 = add i64 %index, %3\0A  %12 = getelementptr inbounds [4 x i8], ptr %b, i64 %11\0A  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16\0A  %14 = getelementptr inbounds nuw i8, ptr %12, i64 32\0A  %15 = getelementptr inbounds nuw i8, ptr %12, i64 48\0A  %16 = getelementptr inbounds nuw i8, ptr %12, i64 64\0A  %17 = getelementptr inbounds nuw i8, ptr %12, i64 80\0A  %18 = getelementptr inbounds nuw i8, ptr %12, i64 96\0A  %19 = getelementptr inbounds nuw i8, ptr %12, i64 112\0A  %wide.load = load <4 x i32>, ptr %12, align 4, !tbaa !16\0A  %wide.load25 = load <4 x i32>, ptr %13, align 4, !tbaa !16\0A  %wide.load26 = load <4 x i32>, ptr %14, align 4, !tbaa !16\0A  %wide.load27 = load <4 x i32>, ptr %15, align 4, !tbaa !16\0A  %wide.load28 = load <4 x i32>, ptr %16, align 4, !tbaa !16\0A  %wide.load29 = load <4 x i32>, ptr %17, align 4, !tbaa !16\0A  %wide.load30 = load <4 x i32>, ptr %18, align 4, !tbaa !16\0A  %wide.load31 = load <4 x i32>, ptr %19, align 4, !tbaa !16\0A  %20 = getelementptr inbounds [4 x i8], ptr %a, i64 %11\0A  %21 = getelementptr inbounds nuw i8, ptr %20, i64 16\0A  %22 = getelementptr inbounds nuw i8, ptr %20, i64 32\0A  %23 = getelementptr inbounds nuw i8, ptr %20, i64 48\0A  %24 = getelementptr inbounds nuw i8, ptr %20, i64 64\0A  %25 = getelementptr inbounds nuw i8, ptr %20, i64 80\0A  %26 = getelementptr inbounds nuw i8, ptr %20, i64 96\0A  %27 = getelementptr inbounds nuw i8, ptr %20, i64 112\0A  store <4 x i32> %wide.load, ptr %20, align 4, !tbaa !16\0A  store <4 x i32> %wide.load25, ptr %21, align 4, !tbaa !16\0A  store <4 x i32> %wide.load26, ptr %22, align 4, !tbaa !16\0A  store <4 x i32> %wide.load27, ptr %23, align 4, !tbaa !16\0A  store <4 x i32> %wide.load28, ptr %24, align 4, !tbaa !16\0A  store <4 x i32> %wide.load29, ptr %25, align 4, !tbaa !16\0A  store <4 x i32> %wide.load30, ptr %26, align 4, !tbaa !16\0A  store <4 x i32> %wide.load31, ptr %27, align 4, !tbaa !16\0A  %index.next = add nuw i64 %index, 32\0A  %28 = icmp eq i64 %index.next, %n.vec\0A  br i1 %28, label %middle.block, label %vector.body, !llvm.loop !20\0A\0Amiddle.block:                                     ; preds = %vector.body\0A  %cmp.n = icmp eq i64 %7, %n.vec\0A  br i1 %cmp.n, label %omp.loop.exit, label %vec.epilog.iter.check\0A\0Avec.epilog.iter.check:                            ; preds = %middle.block\0A  %min.epilog.iters.check = icmp eq i64 %9, 0\0A  br i1 %min.epilog.iters.check, label %omp.inner.for.body.preheader, label %vec.epilog.ph, !prof !23\0A\0Avec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check\0A  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]\0A  %n.vec32 = and i64 %7, 8589934588\0A  %29 = add nsw i64 %n.vec32, %3\0A  br label %vec.epilog.vector.body\0A\0Avec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph\0A  %index33 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next35, %vec.epilog.vector.body ]\0A  %30 = add i64 %index33, %3\0A  %31 = getelementptr inbounds [4 x i8], ptr %b, i64 %30\0A  %wide.load34 = load <4 x i32>, ptr %31, align 4, !tbaa !16\0A  %32 = getelementptr inbounds [4 x i8], ptr %a, i64 %30\0A  store <4 x i32> %wide.load34, ptr %32, align 4, !tbaa !16\0A  %index.next35 = add nuw i64 %index33, 4\0A  %33 = icmp eq i64 %index.next35, %n.vec32\0A  br i1 %33, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !24\0A\0Avec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body\0A  %cmp.n36 = icmp eq i64 %7, %n.vec32\0A  br i1 %cmp.n36, label %omp.loop.exit, label %omp.inner.for.body.preheader\0A\0Aomp.inner.for.body.preheader:                     ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block\0A  %indvars.iv.ph = phi i64 [ %3, %iter.check ], [ %10, %vec.epilog.iter.check ], [ %29, %vec.epilog.middle.block ]\0A  %34 = add i32 %cond, 1\0A  %35 = trunc i64 %indvars.iv.ph to i32\0A  %36 = sub i32 %34, %35\0A  %37 = sub i32 %cond, %35\0A  %xtraiter = and i32 %36, 7\0A  %lcmp.mod.not = icmp eq i32 %xtraiter, 0\0A  br i1 %lcmp.mod.not, label %omp.inner.for.body.prol.loopexit, label %omp.inner.for.body.prol\0A\0Aomp.inner.for.body.prol:                          ; preds = %omp.inner.for.body.preheader, %omp.inner.for.body.prol\0A  %indvars.iv.prol = phi i64 [ %indvars.iv.next.prol, %omp.inner.for.body.prol ], [ %indvars.iv.ph, %omp.inner.for.body.preheader ]\0A  %prol.iter = phi i32 [ %prol.iter.next, %omp.inner.for.body.prol ], [ 0, %omp.inner.for.body.preheader ]\0A  %arrayidx.prol = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv.prol\0A  %38 = load i32, ptr %arrayidx.prol, align 4, !tbaa !16\0A  %arrayidx7.prol = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv.prol\0A  store i32 %38, ptr %arrayidx7.prol, align 4, !tbaa !16\0A  %indvars.iv.next.prol = add nsw i64 %indvars.iv.prol, 1\0A  %prol.iter.next = add i32 %prol.iter, 1\0A  %prol.iter.cmp.not = icmp eq i32 %prol.iter.next, %xtraiter\0A  br i1 %prol.iter.cmp.not, label %omp.inner.for.body.prol.loopexit, label %omp.inner.for.body.prol, !llvm.loop !25\0A\0Aomp.inner.for.body.prol.loopexit:                 ; preds = %omp.inner.for.body.prol, %omp.inner.for.body.preheader\0A  %indvars.iv.unr = phi i64 [ %indvars.iv.ph, %omp.inner.for.body.preheader ], [ %indvars.iv.next.prol, %omp.inner.for.body.prol ]\0A  %39 = icmp ult i32 %37, 7\0A  br i1 %39, label %omp.loop.exit, label %omp.inner.for.body\0A\0Aomp.inner.for.body:                               ; preds = %omp.inner.for.body.prol.loopexit, %omp.inner.for.body\0A  %indvars.iv = phi i64 [ %indvars.iv.next.7, %omp.inner.for.body ], [ %indvars.iv.unr, %omp.inner.for.body.prol.loopexit ]\0A  %arrayidx = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv\0A  %40 = load i32, ptr %arrayidx, align 4, !tbaa !16\0A  %arrayidx7 = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv\0A  store i32 %40, ptr %arrayidx7, align 4, !tbaa !16\0A  %indvars.iv.next = add nsw i64 %indvars.iv, 1\0A  %arrayidx.1 = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv.next\0A  %41 = load i32, ptr %arrayidx.1, align 4, !tbaa !16\0A  %arrayidx7.1 = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv.next\0A  store i32 %41, ptr %arrayidx7.1, align 4, !tbaa !16\0A  %indvars.iv.next.1 = add nsw i64 %indvars.iv, 2\0A  %arrayidx.2 = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv.next.1\0A  %42 = load i32, ptr %arrayidx.2, align 4, !tbaa !16\0A  %arrayidx7.2 = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv.next.1\0A  store i32 %42, ptr %arrayidx7.2, align 4, !tbaa !16\0A  %indvars.iv.next.2 = add nsw i64 %indvars.iv, 3\0A  %arrayidx.3 = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv.next.2\0A  %43 = load i32, ptr %arrayidx.3, align 4, !tbaa !16\0A  %arrayidx7.3 = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv.next.2\0A  store i32 %43, ptr %arrayidx7.3, align 4, !tbaa !16\0A  %indvars.iv.next.3 = add nsw i64 %indvars.iv, 4\0A  %arrayidx.4 = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv.next.3\0A  %44 = load i32, ptr %arrayidx.4, align 4, !tbaa !16\0A  %arrayidx7.4 = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv.next.3\0A  store i32 %44, ptr %arrayidx7.4, align 4, !tbaa !16\0A  %indvars.iv.next.4 = add nsw i64 %indvars.iv, 5\0A  %arrayidx.5 = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv.next.4\0A  %45 = load i32, ptr %arrayidx.5, align 4, !tbaa !16\0A  %arrayidx7.5 = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv.next.4\0A  store i32 %45, ptr %arrayidx7.5, align 4, !tbaa !16\0A  %indvars.iv.next.5 = add nsw i64 %indvars.iv, 6\0A  %arrayidx.6 = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv.next.5\0A  %46 = load i32, ptr %arrayidx.6, align 4, !tbaa !16\0A  %arrayidx7.6 = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv.next.5\0A  store i32 %46, ptr %arrayidx7.6, align 4, !tbaa !16\0A  %indvars.iv.next.6 = add nsw i64 %indvars.iv, 7\0A  %arrayidx.7 = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv.next.6\0A  %47 = load i32, ptr %arrayidx.7, align 4, !tbaa !16\0A  %arrayidx7.7 = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv.next.6\0A  store i32 %47, ptr %arrayidx7.7, align 4, !tbaa !16\0A  %indvars.iv.next.7 = add nsw i64 %indvars.iv, 8\0A  %lftr.wideiv.7 = trunc i64 %indvars.iv.next.7 to i32\0A  %exitcond.not.7 = icmp eq i32 %4, %lftr.wideiv.7\0A  br i1 %exitcond.not.7, label %omp.loop.exit, label %omp.inner.for.body, !llvm.loop !27\0A\0Aomp.loop.exit:                                    ; preds = %omp.inner.for.body.prol.loopexit, %omp.inner.for.body, %middle.block, %vec.epilog.middle.block, %omp.precond.then\0A  call void @__kmpc_for_static_fini(ptr nonnull @2, i32 %0) #3\0A  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.is_last)\0A  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.stride)\0A  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.ub)\0A  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.lb)\0A  br label %omp.precond.end\0A\0Aomp.precond.end:                                  ; preds = %omp.loop.exit, %entry\0A  ret void\0A}\0A\0A; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)\0Adeclare void @llvm.lifetime.start.p0(ptr captures(none)) #2\0A\0A; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)\0Adeclare void @llvm.lifetime.end.p0(ptr captures(none)) #2\0A\0A; Function Attrs: nounwind\0Adeclare void @__kmpc_for_static_init_4(ptr, i32 signext, i32 signext, ptr, ptr, ptr, ptr, i32 signext, i32 signext) local_unnamed_addr #3\0A\0A; Function Attrs: nounwind\0Adeclare void @__kmpc_for_static_fini(ptr, i32 signext) local_unnamed_addr #3\0A\0A; Function Attrs: nounwind\0Adeclare !callback !28 void @__kmpc_fork_call(ptr, i32 signext, ptr, ...) local_unnamed_addr #3\0A\0A; Function Attrs: norecurse nounwind uwtable\0Adefine weak_odr protected void @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13(ptr noalias noundef %__context) #4 {\0Aentry:\0A  %0 = load ptr, ptr %__context, align 8\0A  %1 = load i32, ptr %0, align 8, !tbaa !16\0A  %2 = getelementptr inbounds nuw i8, ptr %__context, i64 8\0A  %a = load ptr, ptr %2, align 8\0A  %3 = getelementptr inbounds nuw i8, ptr %__context, i64 16\0A  %b = load ptr, ptr %3, align 8\0A  %N.casted.sroa.0.0.insert.ext = zext i32 %1 to i64\0A  %4 = load ptr, ptr %a, align 8, !tbaa !17\0A  %5 = load ptr, ptr %b, align 8, !tbaa !17\0A  tail call void (ptr, i32, ptr, ...) @__kmpc_fork_teams(ptr nonnull @1, i32 3, ptr nonnull @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13.omp_outlined, i64 %N.casted.sroa.0.0.insert.ext, ptr %4, ptr %5)\0A  ret void\0A}\0A\0A; Function Attrs: alwaysinline norecurse nounwind uwtable\0Adefine internal void @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13.omp_outlined(ptr noalias nofree noundef readonly captures(none) %.global_tid., ptr noalias nofree readnone captures(none) %.bound_tid., i64 noundef %N, ptr noundef %a, ptr noundef %b) #1 {\0Aentry:\0A  %.omp.comb.lb = alloca i32, align 4\0A  %.omp.comb.ub = alloca i32, align 4\0A  %.omp.stride = alloca i32, align 4\0A  %.omp.is_last = alloca i32, align 4\0A  %N.addr.sroa.0.0.extract.trunc = trunc i64 %N to i32\0A  %cmp4 = icmp sgt i32 %N.addr.sroa.0.0.extract.trunc, 0\0A  br i1 %cmp4, label %omp.precond.then, label %omp.precond.end\0A\0Aomp.precond.then:                                 ; preds = %entry\0A  %sub2 = add nsw i32 %N.addr.sroa.0.0.extract.trunc, -1\0A  %div = udiv i32 %sub2, 3\0A  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.comb.lb) #6\0A  store i32 0, ptr %.omp.comb.lb, align 4, !tbaa !16\0A  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.comb.ub) #6\0A  store i32 %div, ptr %.omp.comb.ub, align 4, !tbaa !16\0A  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.stride) #6\0A  store i32 1, ptr %.omp.stride, align 4, !tbaa !16\0A  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.is_last) #6\0A  store i32 0, ptr %.omp.is_last, align 4, !tbaa !16\0A  %0 = load i32, ptr %.global_tid., align 4, !tbaa !16\0A  call void @__kmpc_for_static_init_4u(ptr nonnull @3, i32 %0, i32 92, ptr nonnull %.omp.is_last, ptr nonnull %.omp.comb.lb, ptr nonnull %.omp.comb.ub, ptr nonnull %.omp.stride, i32 1, i32 1) #3\0A  %1 = load i32, ptr %.omp.comb.ub, align 4, !tbaa !16\0A  %cond10 = call i32 @llvm.umin.i32(i32 %1, i32 %div)\0A  store i32 %cond10, ptr %.omp.comb.ub, align 4, !tbaa !16\0A  %2 = load i32, ptr %.omp.comb.lb, align 4, !tbaa !16\0A  %cmp1224.not = icmp ugt i32 %2, %cond10\0A  br i1 %cmp1224.not, label %omp.loop.exit, label %omp.inner.for.body.lr.ph\0A\0Aomp.inner.for.body.lr.ph:                         ; preds = %omp.precond.then\0A  %N.casted.sroa.0.0.insert.ext = and i64 %N, 2147483647\0A  br label %omp.inner.for.body\0A\0Aomp.inner.for.body:                               ; preds = %omp.inner.for.body.lr.ph, %omp.inner.for.body\0A  %3 = phi i32 [ %cond10, %omp.inner.for.body.lr.ph ], [ %8, %omp.inner.for.body ]\0A  %.omp.iv.025 = phi i32 [ %2, %omp.inner.for.body.lr.ph ], [ %add13, %omp.inner.for.body ]\0A  %4 = load i32, ptr %.omp.comb.lb, align 4\0A  %5 = zext i32 %4 to i64\0A  %6 = zext i32 %3 to i64\0A  call void (ptr, i32, ptr, ...) @__kmpc_fork_call(ptr nonnull @1, i32 5, ptr nonnull @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13.omp_outlined.omp_outlined, i64 %5, i64 %6, i64 %N.casted.sroa.0.0.insert.ext, ptr %a, ptr %b) #3\0A  %7 = load i32, ptr %.omp.stride, align 4, !tbaa !16\0A  %add13 = add i32 %7, %.omp.iv.025\0A  %8 = load i32, ptr %.omp.comb.ub, align 4, !tbaa !16\0A  %add11 = add i32 %8, 1\0A  %cmp12 = icmp ult i32 %add13, %add11\0A  br i1 %cmp12, label %omp.inner.for.body, label %omp.loop.exit\0A\0Aomp.loop.exit:                                    ; preds = %omp.inner.for.body, %omp.precond.then\0A  call void @__kmpc_for_static_fini(ptr nonnull @3, i32 %0) #3\0A  br label %omp.precond.end\0A\0Aomp.precond.end:                                  ; preds = %entry, %omp.loop.exit\0A  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.is_last)\0A  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.stride)\0A  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.comb.ub)\0A  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.comb.lb)\0A  ret void\0A}\0A\0A; Function Attrs: nounwind\0Adeclare void @__kmpc_for_static_init_4u(ptr, i32 signext, i32 signext, ptr, ptr, ptr, ptr, i32 signext, i32 signext) local_unnamed_addr #3\0A\0A; Function Attrs: alwaysinline norecurse nounwind uwtable\0Adefine internal void @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13.omp_outlined.omp_outlined(ptr noalias nofree noundef readonly captures(none) %.global_tid., ptr noalias nofree readnone captures(none) %.bound_tid., i64 noundef %.previous.lb., i64 noundef %.previous.ub., i64 noundef %N, ptr nofree noundef writeonly captures(none) %a, ptr nofree noundef readonly captures(none) %b) #1 {\0Aentry:\0A  %.omp.lb = alloca i32, align 4\0A  %.omp.ub = alloca i32, align 4\0A  %.omp.stride = alloca i32, align 4\0A  %.omp.is_last = alloca i32, align 4\0A  %N.addr.sroa.0.0.extract.trunc = trunc i64 %N to i32\0A  %cmp4 = icmp sgt i32 %N.addr.sroa.0.0.extract.trunc, 0\0A  br i1 %cmp4, label %omp.precond.then, label %omp.precond.end\0A\0Aomp.precond.then:                                 ; preds = %entry\0A  %sub2 = add nsw i32 %N.addr.sroa.0.0.extract.trunc, -1\0A  %div = udiv i32 %sub2, 3\0A  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.lb) #6\0A  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.ub) #6\0A  %conv = trunc i64 %.previous.lb. to i32\0A  %conv5 = trunc i64 %.previous.ub. to i32\0A  store i32 %conv, ptr %.omp.lb, align 4, !tbaa !16\0A  store i32 %conv5, ptr %.omp.ub, align 4, !tbaa !16\0A  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.stride) #6\0A  store i32 1, ptr %.omp.stride, align 4, !tbaa !16\0A  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.is_last) #6\0A  store i32 0, ptr %.omp.is_last, align 4, !tbaa !16\0A  %0 = load i32, ptr %.global_tid., align 4, !tbaa !16\0A  call void @__kmpc_for_static_init_4u(ptr nonnull @2, i32 %0, i32 34, ptr nonnull %.omp.is_last, ptr nonnull %.omp.lb, ptr nonnull %.omp.ub, ptr nonnull %.omp.stride, i32 1, i32 1) #3\0A  %1 = load i32, ptr %.omp.ub, align 4, !tbaa !16\0A  %cond11 = call i32 @llvm.umin.i32(i32 %1, i32 %div)\0A  store i32 %cond11, ptr %.omp.ub, align 4, !tbaa !16\0A  %2 = load i32, ptr %.omp.lb, align 4, !tbaa !16\0A  %cmp13.not29 = icmp ugt i32 %2, %cond11\0A  br i1 %cmp13.not29, label %omp.loop.exit, label %omp.inner.for.body.preheader\0A\0Aomp.inner.for.body.preheader:                     ; preds = %omp.precond.then\0A  %3 = zext nneg i32 %2 to i64\0A  %4 = add nuw nsw i32 %cond11, 1\0A  %5 = add nuw i32 %cond11, 1\0A  %6 = sub nuw i32 %5, %2\0A  %7 = sub nuw i32 %cond11, %2\0A  %xtraiter = and i32 %6, 3\0A  %lcmp.mod.not = icmp eq i32 %xtraiter, 0\0A  br i1 %lcmp.mod.not, label %omp.inner.for.body.prol.loopexit, label %omp.inner.for.body.prol\0A\0Aomp.inner.for.body.prol:                          ; preds = %omp.inner.for.body.preheader, %omp.inner.for.body.prol\0A  %indvars.iv.prol = phi i64 [ %indvars.iv.next.prol, %omp.inner.for.body.prol ], [ %3, %omp.inner.for.body.preheader ]\0A  %prol.iter = phi i32 [ %prol.iter.next, %omp.inner.for.body.prol ], [ 0, %omp.inner.for.body.preheader ]\0A  %sext.prol = mul i64 %indvars.iv.prol, 12884901888\0A  %idxprom.prol = ashr exact i64 %sext.prol, 32\0A  %arrayidx.prol = getelementptr inbounds [4 x i8], ptr %b, i64 %idxprom.prol\0A  %8 = load i32, ptr %arrayidx.prol, align 4, !tbaa !16\0A  %mul15.prol = shl nsw i32 %8, 1\0A  %arrayidx17.prol = getelementptr inbounds [4 x i8], ptr %a, i64 %idxprom.prol\0A  store i32 %mul15.prol, ptr %arrayidx17.prol, align 4, !tbaa !16\0A  %indvars.iv.next.prol = add nuw nsw i64 %indvars.iv.prol, 1\0A  %prol.iter.next = add i32 %prol.iter, 1\0A  %prol.iter.cmp.not = icmp eq i32 %prol.iter.next, %xtraiter\0A  br i1 %prol.iter.cmp.not, label %omp.inner.for.body.prol.loopexit, label %omp.inner.for.body.prol, !llvm.loop !30\0A\0Aomp.inner.for.body.prol.loopexit:                 ; preds = %omp.inner.for.body.prol, %omp.inner.for.body.preheader\0A  %indvars.iv.unr = phi i64 [ %3, %omp.inner.for.body.preheader ], [ %indvars.iv.next.prol, %omp.inner.for.body.prol ]\0A  %9 = icmp samesign ult i32 %7, 3\0A  br i1 %9, label %omp.loop.exit, label %omp.inner.for.body\0A\0Aomp.inner.for.body:                               ; preds = %omp.inner.for.body.prol.loopexit, %omp.inner.for.body\0A  %indvars.iv = phi i64 [ %indvars.iv.next.3, %omp.inner.for.body ], [ %indvars.iv.unr, %omp.inner.for.body.prol.loopexit ]\0A  %sext = mul i64 %indvars.iv, 12884901888\0A  %idxprom = ashr exact i64 %sext, 32\0A  %arrayidx = getelementptr inbounds [4 x i8], ptr %b, i64 %idxprom\0A  %10 = load i32, ptr %arrayidx, align 4, !tbaa !16\0A  %mul15 = shl nsw i32 %10, 1\0A  %arrayidx17 = getelementptr inbounds [4 x i8], ptr %a, i64 %idxprom\0A  store i32 %mul15, ptr %arrayidx17, align 4, !tbaa !16\0A  %11 = mul i64 %indvars.iv, 12884901888\0A  %sext.1 = add i64 %11, 12884901888\0A  %idxprom.1 = ashr exact i64 %sext.1, 32\0A  %arrayidx.1 = getelementptr inbounds [4 x i8], ptr %b, i64 %idxprom.1\0A  %12 = load i32, ptr %arrayidx.1, align 4, !tbaa !16\0A  %mul15.1 = shl nsw i32 %12, 1\0A  %arrayidx17.1 = getelementptr inbounds [4 x i8], ptr %a, i64 %idxprom.1\0A  store i32 %mul15.1, ptr %arrayidx17.1, align 4, !tbaa !16\0A  %13 = mul i64 %indvars.iv, 12884901888\0A  %sext.2 = add i64 %13, 25769803776\0A  %idxprom.2 = ashr exact i64 %sext.2, 32\0A  %arrayidx.2 = getelementptr inbounds [4 x i8], ptr %b, i64 %idxprom.2\0A  %14 = load i32, ptr %arrayidx.2, align 4, !tbaa !16\0A  %mul15.2 = shl nsw i32 %14, 1\0A  %arrayidx17.2 = getelementptr inbounds [4 x i8], ptr %a, i64 %idxprom.2\0A  store i32 %mul15.2, ptr %arrayidx17.2, align 4, !tbaa !16\0A  %15 = mul i64 %indvars.iv, 12884901888\0A  %sext.3 = add i64 %15, 38654705664\0A  %idxprom.3 = ashr exact i64 %sext.3, 32\0A  %arrayidx.3 = getelementptr inbounds [4 x i8], ptr %b, i64 %idxprom.3\0A  %16 = load i32, ptr %arrayidx.3, align 4, !tbaa !16\0A  %mul15.3 = shl nsw i32 %16, 1\0A  %arrayidx17.3 = getelementptr inbounds [4 x i8], ptr %a, i64 %idxprom.3\0A  store i32 %mul15.3, ptr %arrayidx17.3, align 4, !tbaa !16\0A  %indvars.iv.next.3 = add nuw nsw i64 %indvars.iv, 4\0A  %lftr.wideiv.3 = trunc i64 %indvars.iv.next.3 to i32\0A  %exitcond.not.3 = icmp eq i32 %4, %lftr.wideiv.3\0A  br i1 %exitcond.not.3, label %omp.loop.exit, label %omp.inner.for.body\0A\0Aomp.loop.exit:                                    ; preds = %omp.inner.for.body.prol.loopexit, %omp.inner.for.body, %omp.precond.then\0A  call void @__kmpc_for_static_fini(ptr nonnull @2, i32 %0) #3\0A  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.is_last)\0A  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.stride)\0A  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.ub)\0A  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.lb)\0A  br label %omp.precond.end\0A\0Aomp.precond.end:                                  ; preds = %entry, %omp.loop.exit\0A  ret void\0A}\0A\0A; Function Attrs: nounwind\0Adeclare !callback !28 void @__kmpc_fork_teams(ptr, i32 signext, ptr, ...) local_unnamed_addr #3\0A\0A; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)\0Adeclare i32 @llvm.smin.i32(i32, i32) #5\0A\0A; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)\0Adeclare i32 @llvm.umin.i32(i32, i32) #5\0A\0Aattributes #0 = { norecurse nounwind uwtable \22no-trapping-math\22=\22true\22 \22omp_target_num_teams\22=\221\22 \22stack-protector-buffer-size\22=\228\22 \22target-cpu\22=\22ppc64le\22 \22target-features\22=\22+64bit-support,+allow-unaligned-fp-access,+altivec,+bpermd,+cmpb,+crbits,+crypto,+direct-move,+extdiv,+fcpsgn,+fence-keeps-reservation,+fpcvt,+fprnd,+fpu,+fre,+fres,+frsqrte,+frsqrtes,+fsqrt,+fuse-addi-load,+fuse-addis-load,+fusion,+hard-float,+htm,+icbt,+isa-v206-instructions,+isa-v207-instructions,+isel,+ldbrx,+lfiwax,+mfocrf,+partword-atomics,+popcntd,+power8-altivec,+power8-vector,+predictable-select-expensive,+quadword-atomics,+recipprec,+stfiwx,+two-const-nr,+vsx\22 }\0Aattributes #1 = { alwaysinline norecurse nounwind uwtable \22no-trapping-math\22=\22true\22 \22stack-protector-buffer-size\22=\228\22 \22target-cpu\22=\22ppc64le\22 \22target-features\22=\22+64bit-support,+allow-unaligned-fp-access,+altivec,+bpermd,+cmpb,+crbits,+crypto,+direct-move,+extdiv,+fcpsgn,+fence-keeps-reservation,+fpcvt,+fprnd,+fpu,+fre,+fres,+frsqrte,+frsqrtes,+fsqrt,+fuse-addi-load,+fuse-addis-load,+fusion,+hard-float,+htm,+icbt,+isa-v206-instructions,+isa-v207-instructions,+isel,+ldbrx,+lfiwax,+mfocrf,+partword-atomics,+popcntd,+power8-altivec,+power8-vector,+predictable-select-expensive,+quadword-atomics,+recipprec,+stfiwx,+two-const-nr,+vsx\22 }\0Aattributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }\0Aattributes #3 = { nounwind }\0Aattributes #4 = { norecurse nounwind uwtable \22no-trapping-math\22=\22true\22 \22stack-protector-buffer-size\22=\228\22 \22target-cpu\22=\22ppc64le\22 \22target-features\22=\22+64bit-support,+allow-unaligned-fp-access,+altivec,+bpermd,+cmpb,+crbits,+crypto,+direct-move,+extdiv,+fcpsgn,+fence-keeps-reservation,+fpcvt,+fprnd,+fpu,+fre,+fres,+frsqrte,+frsqrtes,+fsqrt,+fuse-addi-load,+fuse-addis-load,+fusion,+hard-float,+htm,+icbt,+isa-v206-instructions,+isa-v207-instructions,+isel,+ldbrx,+lfiwax,+mfocrf,+partword-atomics,+popcntd,+power8-altivec,+power8-vector,+predictable-select-expensive,+quadword-atomics,+recipprec,+stfiwx,+two-const-nr,+vsx\22 }\0Aattributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }\0Aattributes #6 = { memory(readwrite) }\0A\0A!omp_offload.info = !{!0, !1}\0A!llvm.offloading.symbols = !{!2, !3}\0A!llvm.module.flags = !{!4, !5, !6, !7, !8, !9}\0A!llvm.ident = !{!10}\0A!llvm.errno.tbaa = !{!11}\0A\0A!0 = !{i32 0, i32 83, i32 17588344, !\22_Z18kernel_within_loopPiS_ii\22, i32 9, i32 0, i32 0}\0A!1 = !{i32 0, i32 83, i32 17588344, !\22_Z18kernel_within_loopPiS_ii\22, i32 13, i32 0, i32 1}\0A!2 = !{ptr @.offloading.entry_name}\0A!3 = !{ptr @.offloading.entry_name.1}\0A!4 = !{i32 2, !\22debugger-tuning\22, !\22gdb\22}\0A!5 = !{i32 1, !\22target-abi\22, !\22elfv2\22}\0A!6 = !{i32 7, !\22openmp\22, i32 51}\0A!7 = !{i32 7, !\22openmp-device\22, i32 51}\0A!8 = !{i32 8, !\22PIC Level\22, i32 2}\0A!9 = !{i32 7, !\22uwtable\22, i32 2}\0A!10 = !{!\22clang version 24.0.0git (https://github.com/amad00r/llvm-project.git fffc865e3aaa68da988c9d26f623fae26b6b3656)\22}\0A!11 = !{!12, !13, i64 0}\0A!12 = !{!\22__libc_errno\22, !13, i64 0}\0A!13 = !{!\22int\22, !14, i64 0}\0A!14 = !{!\22omnipotent char\22, !15, i64 0}\0A!15 = !{!\22Simple C++ TBAA\22}\0A!16 = !{!13, !13, i64 0}\0A!17 = !{!18, !18, i64 0}\0A!18 = !{!\22p1 int\22, !19, i64 0}\0A!19 = !{!\22any pointer\22, !14, i64 0}\0A!20 = distinct !{!20, !21, !22}\0A!21 = !{!\22llvm.loop.isvectorized\22, i32 1}\0A!22 = !{!\22llvm.loop.unroll.runtime.disable\22}\0A!23 = !{!\22branch_weights\22, i32 4, i32 28}\0A!24 = distinct !{!24, !21, !22}\0A!25 = distinct !{!25, !26}\0A!26 = !{!\22llvm.loop.unroll.disable\22}\0A!27 = distinct !{!27, !21}\0A!28 = !{!29}\0A!29 = !{i64 2, i64 -1, i64 -1, i1 true}\0A!30 = distinct !{!30, !26}\0A\00\00\00", section ".llvm.offloading", align 8, !exclude !0
@llvm.compiler.used = appending global [1 x ptr] [ptr @llvm.embedded.object], section "llvm.metadata"

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @_Z18kernel_within_loopPiS_ii(ptr noundef %a, ptr noundef %b, i32 noundef %N, i32 noundef %num_iters) local_unnamed_addr #0 {
entry:
  %a.addr = alloca ptr, align 8
  %b.addr = alloca ptr, align 8
  %.offload_baseptrs = alloca [6 x ptr], align 8
  %.offload_ptrs = alloca [6 x ptr], align 8
  %.offload_sizes = alloca [6 x i64], align 8
  %kernel_args = alloca %struct.__tgt_kernel_arguments, align 8
  %.offload_baseptrs8 = alloca [6 x ptr], align 8
  %.offload_ptrs9 = alloca [6 x ptr], align 8
  %.offload_sizes11 = alloca [6 x i64], align 8
  %kernel_args17 = alloca %struct.__tgt_kernel_arguments, align 8
  store ptr %a, ptr %a.addr, align 8, !tbaa !17
  store ptr %b, ptr %b.addr, align 8, !tbaa !17
  %cmp20 = icmp sgt i32 %num_iters, 0
  br i1 %cmp20, label %for.body.lr.ph, label %entry.for.end_crit_edge

entry.for.end_crit_edge:                          ; preds = %entry
  %.pre22 = sext i32 %N to i64
  br label %for.end

for.body.lr.ph:                                   ; preds = %entry
  %N.casted.sroa.0.0.insert.ext = zext i32 %N to i64
  %conv = sext i32 %N to i64
  %0 = shl nuw nsw i64 %conv, 2
  %1 = getelementptr inbounds nuw i8, ptr %.offload_baseptrs, i64 8
  %2 = getelementptr inbounds nuw i8, ptr %.offload_ptrs, i64 8
  %3 = getelementptr inbounds nuw i8, ptr %.offload_sizes, i64 8
  %4 = getelementptr inbounds nuw i8, ptr %.offload_baseptrs, i64 16
  %5 = getelementptr inbounds nuw i8, ptr %.offload_ptrs, i64 16
  %6 = getelementptr inbounds nuw i8, ptr %.offload_baseptrs, i64 24
  %7 = getelementptr inbounds nuw i8, ptr %.offload_ptrs, i64 24
  %8 = getelementptr inbounds nuw i8, ptr %.offload_sizes, i64 24
  %9 = getelementptr inbounds nuw i8, ptr %.offload_baseptrs, i64 32
  %10 = getelementptr inbounds nuw i8, ptr %.offload_ptrs, i64 32
  %11 = getelementptr inbounds nuw i8, ptr %.offload_baseptrs, i64 40
  %12 = getelementptr inbounds nuw i8, ptr %.offload_ptrs, i64 40
  %13 = getelementptr inbounds nuw i8, ptr %kernel_args, i64 4
  %14 = getelementptr inbounds nuw i8, ptr %kernel_args, i64 8
  %15 = getelementptr inbounds nuw i8, ptr %kernel_args, i64 16
  %16 = getelementptr inbounds nuw i8, ptr %kernel_args, i64 24
  %17 = getelementptr inbounds nuw i8, ptr %kernel_args, i64 32
  %18 = getelementptr inbounds nuw i8, ptr %kernel_args, i64 40
  %19 = getelementptr inbounds nuw i8, ptr %kernel_args, i64 72
  %.fca.1.gep6 = getelementptr inbounds nuw i8, ptr %kernel_args, i64 76
  %20 = getelementptr inbounds nuw i8, ptr %.offload_baseptrs8, i64 8
  %21 = getelementptr inbounds nuw i8, ptr %.offload_ptrs9, i64 8
  %22 = getelementptr inbounds nuw i8, ptr %.offload_sizes11, i64 8
  %23 = getelementptr inbounds nuw i8, ptr %.offload_baseptrs8, i64 16
  %24 = getelementptr inbounds nuw i8, ptr %.offload_ptrs9, i64 16
  %25 = getelementptr inbounds nuw i8, ptr %.offload_baseptrs8, i64 24
  %26 = getelementptr inbounds nuw i8, ptr %.offload_ptrs9, i64 24
  %27 = getelementptr inbounds nuw i8, ptr %.offload_sizes11, i64 24
  %28 = getelementptr inbounds nuw i8, ptr %.offload_baseptrs8, i64 32
  %29 = getelementptr inbounds nuw i8, ptr %.offload_ptrs9, i64 32
  %30 = getelementptr inbounds nuw i8, ptr %.offload_baseptrs8, i64 40
  %31 = getelementptr inbounds nuw i8, ptr %.offload_ptrs9, i64 40
  %cmp13 = icmp eq i32 %N, 0
  %sub14 = add i32 %N, -1
  %div = udiv i32 %sub14, 3
  %add = add nuw nsw i32 %div, 1
  %32 = getelementptr inbounds nuw i8, ptr %kernel_args17, i64 4
  %33 = getelementptr inbounds nuw i8, ptr %kernel_args17, i64 8
  %34 = getelementptr inbounds nuw i8, ptr %kernel_args17, i64 16
  %35 = getelementptr inbounds nuw i8, ptr %kernel_args17, i64 24
  %36 = getelementptr inbounds nuw i8, ptr %kernel_args17, i64 32
  %37 = getelementptr inbounds nuw i8, ptr %kernel_args17, i64 40
  %38 = getelementptr inbounds nuw i8, ptr %kernel_args17, i64 56
  %39 = getelementptr inbounds nuw i8, ptr %kernel_args17, i64 64
  %narrow = select i1 %cmp13, i32 0, i32 %add
  %spec.select = zext nneg i32 %narrow to i64
  br label %for.body

for.body:                                         ; preds = %for.body.lr.ph, %for.inc
  %i.021 = phi i32 [ 0, %for.body.lr.ph ], [ %inc, %for.inc ]
  %40 = load ptr, ptr %a.addr, align 8, !tbaa !17
  %41 = load ptr, ptr %b.addr, align 8, !tbaa !17
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(48) %.offload_sizes, ptr noundef nonnull align 16 dereferenceable(48) @.offload_sizes.1, i64 48, i1 false)
  store i64 %N.casted.sroa.0.0.insert.ext, ptr %.offload_baseptrs, align 8
  store i64 %N.casted.sroa.0.0.insert.ext, ptr %.offload_ptrs, align 8
  store ptr %40, ptr %1, align 8
  store ptr %40, ptr %2, align 8
  store i64 %0, ptr %3, align 8
  store ptr %a.addr, ptr %4, align 8
  store ptr %40, ptr %5, align 8
  store ptr %41, ptr %6, align 8
  store ptr %41, ptr %7, align 8
  store i64 %0, ptr %8, align 8
  store ptr %b.addr, ptr %9, align 8
  store ptr %41, ptr %10, align 8
  store ptr null, ptr %11, align 8
  store ptr null, ptr %12, align 8
  store i32 5, ptr %kernel_args, align 8
  store i32 6, ptr %13, align 4
  store ptr %.offload_baseptrs, ptr %14, align 8
  store ptr %.offload_ptrs, ptr %15, align 8
  store ptr %.offload_sizes, ptr %16, align 8
  store ptr @.offload_maptypes.2, ptr %17, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %18, i8 0, i64 32, i1 false)
  store i32 1, ptr %19, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %.fca.1.gep6, i8 0, i64 24, i1 false)
  %42 = call i32 @__tgt_target_kernel(ptr nonnull @1, i64 -1, i32 1, i32 0, ptr nonnull @.__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9.region_id, ptr nonnull %kernel_args)
  %.not = icmp eq i32 %42, 0
  br i1 %.not, label %omp_offload.cont, label %omp_offload.failed

omp_offload.failed:                               ; preds = %for.body
  call void (ptr, i32, ptr, ...) @__kmpc_fork_call(ptr nonnull @1, i32 3, ptr nonnull @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9.omp_outlined, i64 range(i64 0, 4294967296) %N.casted.sroa.0.0.insert.ext, ptr %40, ptr %41)
  br label %omp_offload.cont

omp_offload.cont:                                 ; preds = %omp_offload.failed, %for.body
  %43 = load ptr, ptr %a.addr, align 8, !tbaa !17
  %44 = load ptr, ptr %b.addr, align 8, !tbaa !17
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(48) %.offload_sizes11, ptr noundef nonnull align 16 dereferenceable(48) @.offload_sizes.1, i64 48, i1 false)
  store i64 %N.casted.sroa.0.0.insert.ext, ptr %.offload_baseptrs8, align 8
  store i64 %N.casted.sroa.0.0.insert.ext, ptr %.offload_ptrs9, align 8
  store ptr %43, ptr %20, align 8
  store ptr %43, ptr %21, align 8
  store i64 %0, ptr %22, align 8
  store ptr %a.addr, ptr %23, align 8
  store ptr %43, ptr %24, align 8
  store ptr %44, ptr %25, align 8
  store ptr %44, ptr %26, align 8
  store i64 %0, ptr %27, align 8
  store ptr %b.addr, ptr %28, align 8
  store ptr %44, ptr %29, align 8
  store ptr null, ptr %30, align 8
  store ptr null, ptr %31, align 8
  store i32 5, ptr %kernel_args17, align 8
  store i32 6, ptr %32, align 4
  store ptr %.offload_baseptrs8, ptr %33, align 8
  store ptr %.offload_ptrs9, ptr %34, align 8
  store ptr %.offload_sizes11, ptr %35, align 8
  store ptr @.offload_maptypes.2, ptr %36, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %37, i8 0, i64 16, i1 false)
  store i64 %spec.select, ptr %38, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(36) %39, i8 0, i64 36, i1 false)
  %45 = call i32 @__tgt_target_kernel(ptr nonnull @1, i64 -1, i32 0, i32 0, ptr nonnull @.__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13.region_id, ptr nonnull %kernel_args17)
  %.not19 = icmp eq i32 %45, 0
  br i1 %.not19, label %for.inc, label %omp_offload.failed18

omp_offload.failed18:                             ; preds = %omp_offload.cont
  call void (ptr, i32, ptr, ...) @__kmpc_fork_teams(ptr nonnull @1, i32 3, ptr nonnull @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13.omp_outlined, i64 range(i64 0, 4294967296) %N.casted.sroa.0.0.insert.ext, ptr %43, ptr %44)
  br label %for.inc

for.inc:                                          ; preds = %omp_offload.cont, %omp_offload.failed18
  %inc = add nuw nsw i32 %i.021, 1
  %exitcond.not = icmp eq i32 %inc, %num_iters
  br i1 %exitcond.not, label %for.end.loopexit, label %for.body, !llvm.loop !20

for.end.loopexit:                                 ; preds = %for.inc
  %.pre = load ptr, ptr %a.addr, align 8, !tbaa !17
  br label %for.end

for.end:                                          ; preds = %entry.for.end_crit_edge, %for.end.loopexit
  %.pre-phi = phi i64 [ %.pre22, %entry.for.end_crit_edge ], [ %conv, %for.end.loopexit ]
  %46 = phi ptr [ %a, %entry.for.end_crit_edge ], [ %.pre, %for.end.loopexit ]
  %47 = getelementptr [4 x i8], ptr %46, i64 %.pre-phi
  %arrayidx21 = getelementptr i8, ptr %47, i64 -4
  %48 = load i32, ptr %arrayidx21, align 4, !tbaa !22
  ret i32 %48
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: alwaysinline nounwind uwtable
define internal void @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l9.omp_outlined(ptr noalias nofree noundef readonly captures(none) %.global_tid., ptr noalias nofree readnone captures(none) %.bound_tid., i64 noundef %N, ptr nofree noundef writeonly captures(none) %a, ptr nofree noundef readonly captures(none) %b) #2 {
entry:
  %b15 = ptrtoaddr ptr %b to i64
  %a14 = ptrtoaddr ptr %a to i64
  %.omp.lb = alloca i32, align 4
  %.omp.ub = alloca i32, align 4
  %.omp.stride = alloca i32, align 4
  %.omp.is_last = alloca i32, align 4
  %N.addr.sroa.0.0.extract.trunc = trunc i64 %N to i32
  %cmp = icmp sgt i32 %N.addr.sroa.0.0.extract.trunc, 0
  br i1 %cmp, label %omp.precond.then, label %omp.precond.end

omp.precond.then:                                 ; preds = %entry
  %sub2 = add nsw i32 %N.addr.sroa.0.0.extract.trunc, -1
  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.lb)
  store i32 0, ptr %.omp.lb, align 4, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.ub)
  store i32 %sub2, ptr %.omp.ub, align 4, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.stride)
  store i32 1, ptr %.omp.stride, align 4, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.is_last)
  store i32 0, ptr %.omp.is_last, align 4, !tbaa !22
  %0 = load i32, ptr %.global_tid., align 4, !tbaa !22
  call void @__kmpc_for_static_init_4(ptr nonnull @2, i32 %0, i32 34, ptr nonnull %.omp.is_last, ptr nonnull %.omp.lb, ptr nonnull %.omp.ub, ptr nonnull %.omp.stride, i32 1, i32 1)
  %1 = load i32, ptr %.omp.ub, align 4, !tbaa !22
  %cond = call i32 @llvm.smin.i32(i32 %1, i32 %sub2)
  store i32 %cond, ptr %.omp.ub, align 4, !tbaa !22
  %2 = load i32, ptr %.omp.lb, align 4, !tbaa !22
  %cmp5.not8 = icmp sgt i32 %2, %cond
  br i1 %cmp5.not8, label %omp.loop.exit, label %omp.inner.for.body.preheader

omp.inner.for.body.preheader:                     ; preds = %omp.precond.then
  %3 = sext i32 %2 to i64
  %4 = add nsw i32 %cond, 1
  %5 = sub i32 %cond, %2
  %6 = zext i32 %5 to i64
  %7 = add nuw nsw i64 %6, 1
  %min.iters.check = icmp ult i32 %5, 7
  %8 = sub i64 %b15, %a14
  %diff.check = icmp ugt i64 %8, -32
  %or.cond = or i1 %min.iters.check, %diff.check
  br i1 %or.cond, label %omp.inner.for.body.preheader17, label %vector.ph

vector.ph:                                        ; preds = %omp.inner.for.body.preheader
  %n.vec = and i64 %7, 8589934584
  %9 = add nsw i64 %n.vec, %3
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %10 = add i64 %index, %3
  %11 = getelementptr inbounds [4 x i8], ptr %b, i64 %10
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %wide.load = load <4 x i32>, ptr %11, align 4, !tbaa !22
  %wide.load16 = load <4 x i32>, ptr %12, align 4, !tbaa !22
  %13 = getelementptr inbounds [4 x i8], ptr %a, i64 %10
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 16
  store <4 x i32> %wide.load, ptr %13, align 4, !tbaa !22
  store <4 x i32> %wide.load16, ptr %14, align 4, !tbaa !22
  %index.next = add nuw i64 %index, 8
  %15 = icmp eq i64 %index.next, %n.vec
  br i1 %15, label %middle.block, label %vector.body, !llvm.loop !23

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %7, %n.vec
  br i1 %cmp.n, label %omp.loop.exit, label %omp.inner.for.body.preheader17

omp.inner.for.body.preheader17:                   ; preds = %omp.inner.for.body.preheader, %middle.block
  %indvars.iv.ph = phi i64 [ %3, %omp.inner.for.body.preheader ], [ %9, %middle.block ]
  %16 = add i32 %cond, 1
  %17 = trunc i64 %indvars.iv.ph to i32
  %18 = sub i32 %16, %17
  %19 = sub i32 %cond, %17
  %xtraiter = and i32 %18, 3
  %lcmp.mod.not = icmp eq i32 %xtraiter, 0
  br i1 %lcmp.mod.not, label %omp.inner.for.body.prol.loopexit, label %omp.inner.for.body.prol

omp.inner.for.body.prol:                          ; preds = %omp.inner.for.body.preheader17, %omp.inner.for.body.prol
  %indvars.iv.prol = phi i64 [ %indvars.iv.next.prol, %omp.inner.for.body.prol ], [ %indvars.iv.ph, %omp.inner.for.body.preheader17 ]
  %prol.iter = phi i32 [ %prol.iter.next, %omp.inner.for.body.prol ], [ 0, %omp.inner.for.body.preheader17 ]
  %arrayidx.prol = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv.prol
  %20 = load i32, ptr %arrayidx.prol, align 4, !tbaa !22
  %arrayidx7.prol = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv.prol
  store i32 %20, ptr %arrayidx7.prol, align 4, !tbaa !22
  %indvars.iv.next.prol = add nsw i64 %indvars.iv.prol, 1
  %prol.iter.next = add i32 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i32 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %omp.inner.for.body.prol.loopexit, label %omp.inner.for.body.prol, !llvm.loop !26

omp.inner.for.body.prol.loopexit:                 ; preds = %omp.inner.for.body.prol, %omp.inner.for.body.preheader17
  %indvars.iv.unr = phi i64 [ %indvars.iv.ph, %omp.inner.for.body.preheader17 ], [ %indvars.iv.next.prol, %omp.inner.for.body.prol ]
  %21 = icmp ult i32 %19, 3
  br i1 %21, label %omp.loop.exit, label %omp.inner.for.body

omp.inner.for.body:                               ; preds = %omp.inner.for.body.prol.loopexit, %omp.inner.for.body
  %indvars.iv = phi i64 [ %indvars.iv.next.3, %omp.inner.for.body ], [ %indvars.iv.unr, %omp.inner.for.body.prol.loopexit ]
  %arrayidx = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv
  %22 = load i32, ptr %arrayidx, align 4, !tbaa !22
  %arrayidx7 = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv
  store i32 %22, ptr %arrayidx7, align 4, !tbaa !22
  %indvars.iv.next = add nsw i64 %indvars.iv, 1
  %arrayidx.1 = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv.next
  %23 = load i32, ptr %arrayidx.1, align 4, !tbaa !22
  %arrayidx7.1 = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv.next
  store i32 %23, ptr %arrayidx7.1, align 4, !tbaa !22
  %indvars.iv.next.1 = add nsw i64 %indvars.iv, 2
  %arrayidx.2 = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv.next.1
  %24 = load i32, ptr %arrayidx.2, align 4, !tbaa !22
  %arrayidx7.2 = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv.next.1
  store i32 %24, ptr %arrayidx7.2, align 4, !tbaa !22
  %indvars.iv.next.2 = add nsw i64 %indvars.iv, 3
  %arrayidx.3 = getelementptr inbounds [4 x i8], ptr %b, i64 %indvars.iv.next.2
  %25 = load i32, ptr %arrayidx.3, align 4, !tbaa !22
  %arrayidx7.3 = getelementptr inbounds [4 x i8], ptr %a, i64 %indvars.iv.next.2
  store i32 %25, ptr %arrayidx7.3, align 4, !tbaa !22
  %indvars.iv.next.3 = add nsw i64 %indvars.iv, 4
  %lftr.wideiv.3 = trunc i64 %indvars.iv.next.3 to i32
  %exitcond.not.3 = icmp eq i32 %4, %lftr.wideiv.3
  br i1 %exitcond.not.3, label %omp.loop.exit, label %omp.inner.for.body, !llvm.loop !28

omp.loop.exit:                                    ; preds = %omp.inner.for.body.prol.loopexit, %omp.inner.for.body, %middle.block, %omp.precond.then
  call void @__kmpc_for_static_fini(ptr nonnull @2, i32 %0)
  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.is_last)
  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.stride)
  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.ub)
  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.lb)
  br label %omp.precond.end

omp.precond.end:                                  ; preds = %omp.loop.exit, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nounwind
declare void @__kmpc_for_static_init_4(ptr, i32, i32, ptr, ptr, ptr, ptr, i32, i32) local_unnamed_addr #3

; Function Attrs: nounwind
declare void @__kmpc_for_static_fini(ptr, i32) local_unnamed_addr #3

; Function Attrs: nounwind
declare !callback !29 void @__kmpc_fork_call(ptr, i32, ptr, ...) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: nounwind
declare i32 @__tgt_target_kernel(ptr, i64, i32, i32, ptr, ptr) local_unnamed_addr #3

; Function Attrs: alwaysinline norecurse nounwind uwtable
define internal void @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13.omp_outlined(ptr noalias nofree noundef readonly captures(none) %.global_tid., ptr noalias nofree readnone captures(none) %.bound_tid., i64 noundef %N, ptr noundef %a, ptr noundef %b) #4 {
entry:
  %.omp.comb.lb = alloca i32, align 4
  %.omp.comb.ub = alloca i32, align 4
  %.omp.stride = alloca i32, align 4
  %.omp.is_last = alloca i32, align 4
  %N.addr.sroa.0.0.extract.trunc = trunc i64 %N to i32
  %cmp4 = icmp sgt i32 %N.addr.sroa.0.0.extract.trunc, 0
  br i1 %cmp4, label %omp.precond.then, label %omp.precond.end

omp.precond.then:                                 ; preds = %entry
  %sub2 = add nsw i32 %N.addr.sroa.0.0.extract.trunc, -1
  %div = udiv i32 %sub2, 3
  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.comb.lb)
  store i32 0, ptr %.omp.comb.lb, align 4, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.comb.ub)
  store i32 %div, ptr %.omp.comb.ub, align 4, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.stride)
  store i32 1, ptr %.omp.stride, align 4, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.is_last)
  store i32 0, ptr %.omp.is_last, align 4, !tbaa !22
  %0 = load i32, ptr %.global_tid., align 4, !tbaa !22
  call void @__kmpc_for_static_init_4u(ptr nonnull @3, i32 %0, i32 92, ptr nonnull %.omp.is_last, ptr nonnull %.omp.comb.lb, ptr nonnull %.omp.comb.ub, ptr nonnull %.omp.stride, i32 1, i32 1)
  %1 = load i32, ptr %.omp.comb.ub, align 4, !tbaa !22
  %cond10 = call i32 @llvm.umin.i32(i32 %1, i32 %div)
  store i32 %cond10, ptr %.omp.comb.ub, align 4, !tbaa !22
  %2 = load i32, ptr %.omp.comb.lb, align 4, !tbaa !22
  %cmp1211.not = icmp ugt i32 %2, %cond10
  br i1 %cmp1211.not, label %omp.loop.exit, label %omp.inner.for.body.lr.ph

omp.inner.for.body.lr.ph:                         ; preds = %omp.precond.then
  %N.casted.sroa.0.0.insert.ext = and i64 %N, 2147483647
  br label %omp.inner.for.body

omp.inner.for.body:                               ; preds = %omp.inner.for.body.lr.ph, %omp.inner.for.body
  %3 = phi i32 [ %cond10, %omp.inner.for.body.lr.ph ], [ %8, %omp.inner.for.body ]
  %.omp.iv.012 = phi i32 [ %2, %omp.inner.for.body.lr.ph ], [ %add13, %omp.inner.for.body ]
  %4 = load i32, ptr %.omp.comb.lb, align 4
  %5 = zext i32 %4 to i64
  %6 = zext i32 %3 to i64
  call void (ptr, i32, ptr, ...) @__kmpc_fork_call(ptr nonnull @1, i32 5, ptr nonnull @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13.omp_outlined.omp_outlined, i64 %5, i64 %6, i64 %N.casted.sroa.0.0.insert.ext, ptr %a, ptr %b)
  %7 = load i32, ptr %.omp.stride, align 4, !tbaa !22
  %add13 = add i32 %7, %.omp.iv.012
  %8 = load i32, ptr %.omp.comb.ub, align 4, !tbaa !22
  %add11 = add i32 %8, 1
  %cmp12 = icmp ult i32 %add13, %add11
  br i1 %cmp12, label %omp.inner.for.body, label %omp.loop.exit

omp.loop.exit:                                    ; preds = %omp.inner.for.body, %omp.precond.then
  call void @__kmpc_for_static_fini(ptr nonnull @3, i32 %0)
  br label %omp.precond.end

omp.precond.end:                                  ; preds = %entry, %omp.loop.exit
  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.is_last)
  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.stride)
  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.comb.ub)
  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.comb.lb)
  ret void
}

; Function Attrs: nounwind
declare void @__kmpc_for_static_init_4u(ptr, i32, i32, ptr, ptr, ptr, ptr, i32, i32) local_unnamed_addr #3

; Function Attrs: alwaysinline nounwind uwtable
define internal void @__omp_offloading_53_10c6078__Z18kernel_within_loopPiS_ii_l13.omp_outlined.omp_outlined(ptr noalias nofree noundef readonly captures(none) %.global_tid., ptr noalias nofree readnone captures(none) %.bound_tid., i64 noundef %.previous.lb., i64 noundef %.previous.ub., i64 noundef %N, ptr nofree noundef writeonly captures(none) %a, ptr nofree noundef readonly captures(none) %b) #2 {
entry:
  %.omp.lb = alloca i32, align 4
  %.omp.ub = alloca i32, align 4
  %.omp.stride = alloca i32, align 4
  %.omp.is_last = alloca i32, align 4
  %N.addr.sroa.0.0.extract.trunc = trunc i64 %N to i32
  %cmp4 = icmp sgt i32 %N.addr.sroa.0.0.extract.trunc, 0
  br i1 %cmp4, label %omp.precond.then, label %omp.precond.end

omp.precond.then:                                 ; preds = %entry
  %sub2 = add nsw i32 %N.addr.sroa.0.0.extract.trunc, -1
  %div = udiv i32 %sub2, 3
  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.lb)
  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.ub)
  %conv = trunc i64 %.previous.lb. to i32
  %conv5 = trunc i64 %.previous.ub. to i32
  store i32 %conv, ptr %.omp.lb, align 4, !tbaa !22
  store i32 %conv5, ptr %.omp.ub, align 4, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.stride)
  store i32 1, ptr %.omp.stride, align 4, !tbaa !22
  call void @llvm.lifetime.start.p0(ptr nonnull %.omp.is_last)
  store i32 0, ptr %.omp.is_last, align 4, !tbaa !22
  %0 = load i32, ptr %.global_tid., align 4, !tbaa !22
  call void @__kmpc_for_static_init_4u(ptr nonnull @2, i32 %0, i32 34, ptr nonnull %.omp.is_last, ptr nonnull %.omp.lb, ptr nonnull %.omp.ub, ptr nonnull %.omp.stride, i32 1, i32 1)
  %1 = load i32, ptr %.omp.ub, align 4, !tbaa !22
  %cond11 = call i32 @llvm.umin.i32(i32 %1, i32 %div)
  store i32 %cond11, ptr %.omp.ub, align 4, !tbaa !22
  %2 = load i32, ptr %.omp.lb, align 4, !tbaa !22
  %cmp13.not11 = icmp ugt i32 %2, %cond11
  br i1 %cmp13.not11, label %omp.loop.exit, label %omp.inner.for.body.preheader

omp.inner.for.body.preheader:                     ; preds = %omp.precond.then
  %3 = zext nneg i32 %2 to i64
  %4 = add nuw nsw i32 %cond11, 1
  %5 = add i32 %cond11, %2
  %6 = and i32 %5, 1
  %lcmp.mod.not.not = icmp eq i32 %6, 0
  br i1 %lcmp.mod.not.not, label %omp.inner.for.body.prol, label %omp.inner.for.body.prol.loopexit

omp.inner.for.body.prol:                          ; preds = %omp.inner.for.body.preheader
  %sext.prol = mul i64 %3, 12884901888
  %idxprom.prol = ashr exact i64 %sext.prol, 32
  %arrayidx.prol = getelementptr inbounds [4 x i8], ptr %b, i64 %idxprom.prol
  %7 = load i32, ptr %arrayidx.prol, align 4, !tbaa !22
  %mul15.prol = shl nsw i32 %7, 1
  %arrayidx17.prol = getelementptr inbounds [4 x i8], ptr %a, i64 %idxprom.prol
  store i32 %mul15.prol, ptr %arrayidx17.prol, align 4, !tbaa !22
  %indvars.iv.next.prol = add nuw nsw i64 %3, 1
  br label %omp.inner.for.body.prol.loopexit

omp.inner.for.body.prol.loopexit:                 ; preds = %omp.inner.for.body.prol, %omp.inner.for.body.preheader
  %indvars.iv.unr = phi i64 [ %3, %omp.inner.for.body.preheader ], [ %indvars.iv.next.prol, %omp.inner.for.body.prol ]
  %8 = icmp eq i32 %cond11, %2
  br i1 %8, label %omp.loop.exit, label %omp.inner.for.body

omp.inner.for.body:                               ; preds = %omp.inner.for.body.prol.loopexit, %omp.inner.for.body
  %indvars.iv = phi i64 [ %indvars.iv.next.1, %omp.inner.for.body ], [ %indvars.iv.unr, %omp.inner.for.body.prol.loopexit ]
  %sext = mul i64 %indvars.iv, 12884901888
  %idxprom = ashr exact i64 %sext, 32
  %arrayidx = getelementptr inbounds [4 x i8], ptr %b, i64 %idxprom
  %9 = load i32, ptr %arrayidx, align 4, !tbaa !22
  %mul15 = shl nsw i32 %9, 1
  %arrayidx17 = getelementptr inbounds [4 x i8], ptr %a, i64 %idxprom
  store i32 %mul15, ptr %arrayidx17, align 4, !tbaa !22
  %10 = mul i64 %indvars.iv, 12884901888
  %sext.1 = add i64 %10, 12884901888
  %idxprom.1 = ashr exact i64 %sext.1, 32
  %arrayidx.1 = getelementptr inbounds [4 x i8], ptr %b, i64 %idxprom.1
  %11 = load i32, ptr %arrayidx.1, align 4, !tbaa !22
  %mul15.1 = shl nsw i32 %11, 1
  %arrayidx17.1 = getelementptr inbounds [4 x i8], ptr %a, i64 %idxprom.1
  store i32 %mul15.1, ptr %arrayidx17.1, align 4, !tbaa !22
  %indvars.iv.next.1 = add nuw nsw i64 %indvars.iv, 2
  %lftr.wideiv.1 = trunc i64 %indvars.iv.next.1 to i32
  %exitcond.not.1 = icmp eq i32 %4, %lftr.wideiv.1
  br i1 %exitcond.not.1, label %omp.loop.exit, label %omp.inner.for.body

omp.loop.exit:                                    ; preds = %omp.inner.for.body.prol.loopexit, %omp.inner.for.body, %omp.precond.then
  call void @__kmpc_for_static_fini(ptr nonnull @2, i32 %0)
  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.is_last)
  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.stride)
  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.ub)
  call void @llvm.lifetime.end.p0(ptr nonnull %.omp.lb)
  br label %omp.precond.end

omp.precond.end:                                  ; preds = %entry, %omp.loop.exit
  ret void
}

; Function Attrs: nounwind
declare !callback !29 void @__kmpc_fork_teams(ptr, i32, ptr, ...) local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #5

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #6

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { alwaysinline nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { alwaysinline norecurse nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }

!omp_offload.info = !{!1, !2}
!llvm.offloading.symbols = !{!3, !4}
!llvm.module.flags = !{!5, !6, !7, !8, !9}
!llvm.ident = !{!10}
!llvm.errno.tbaa = !{!11}
!llvm.embedded.objects = !{!16}

!0 = !{}
!1 = !{i32 0, i32 83, i32 17588344, !"_Z18kernel_within_loopPiS_ii", i32 9, i32 0, i32 0}
!2 = !{i32 0, i32 83, i32 17588344, !"_Z18kernel_within_loopPiS_ii", i32 13, i32 0, i32 1}
!3 = !{ptr @.offloading.entry_name}
!4 = !{ptr @.offloading.entry_name.3}
!5 = !{i32 2, !"debugger-tuning", !"gdb"}
!6 = !{i32 7, !"openmp", i32 51}
!7 = !{i32 8, !"PIC Level", i32 2}
!8 = !{i32 7, !"PIE Level", i32 2}
!9 = !{i32 7, !"uwtable", i32 2}
!10 = !{!"clang version 24.0.0git (https://github.com/amad00r/llvm-project.git fffc865e3aaa68da988c9d26f623fae26b6b3656)"}
!11 = !{!12, !13, i64 0}
!12 = !{!"__libc_errno", !13, i64 0}
!13 = !{!"int", !14, i64 0}
!14 = !{!"omnipotent char", !15, i64 0}
!15 = !{!"Simple C++ TBAA"}
!16 = !{ptr @llvm.embedded.object, !".llvm.offloading"}
!17 = !{!18, !18, i64 0}
!18 = !{!"p1 int", !19, i64 0}
!19 = !{!"any pointer", !14, i64 0}
!20 = distinct !{!20, !21}
!21 = !{!"llvm.loop.mustprogress"}
!22 = !{!13, !13, i64 0}
!23 = distinct !{!23, !24, !25}
!24 = !{!"llvm.loop.isvectorized", i32 1}
!25 = !{!"llvm.loop.unroll.runtime.disable"}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.unroll.disable"}
!28 = distinct !{!28, !24}
!29 = !{!30}
!30 = !{i64 2, i64 -1, i64 -1, i1 true}

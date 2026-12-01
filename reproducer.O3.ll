; ModuleID = 'reproducer.c'
source_filename = "reproducer.c"
target datalayout = "e-m:e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-p10:32:32-p11:32:32-p12:32:32-p13:32:32-p14:32:32-p15:32:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgpu9.0a-amd-amdhsa"

%struct.ident_t = type { i32, i32, i32, i32, ptr }
%struct.DynamicEnvironmentTy = type { i16 }
%struct.KernelEnvironmentTy = type { %struct.ConfigurationEnvironmentTy, ptr, ptr }
%struct.ConfigurationEnvironmentTy = type { i8, i8, i8, i32, i32, i32, i32, i32 }

@__omp_rtl_debug_kind = weak_odr hidden local_unnamed_addr addrspace(1) constant i32 0
@__omp_rtl_assume_teams_oversubscription = weak_odr hidden local_unnamed_addr addrspace(1) constant i32 0
@__omp_rtl_assume_threads_oversubscription = weak_odr hidden local_unnamed_addr addrspace(1) constant i32 0
@__omp_rtl_assume_no_thread_state = weak_odr hidden local_unnamed_addr addrspace(1) constant i32 0
@__omp_rtl_assume_no_nested_parallelism = weak_odr hidden local_unnamed_addr addrspace(1) constant i32 0
@0 = private unnamed_addr addrspace(1) constant [23 x i8] c";unknown;unknown;0;0;;\00", align 1
@1 = private unnamed_addr addrspace(1) constant %struct.ident_t { i32 0, i32 2, i32 0, i32 22, ptr addrspacecast (ptr addrspace(1) @0 to ptr) }, align 8
@__omp_offloading_54_4234fca_foo_l11_dynamic_environment = weak_odr protected addrspace(1) global %struct.DynamicEnvironmentTy zeroinitializer
@__omp_offloading_54_4234fca_foo_l11_kernel_environment = weak_odr protected addrspace(1) constant %struct.KernelEnvironmentTy { %struct.ConfigurationEnvironmentTy { i8 0, i8 0, i8 2, i32 1, i32 256, i32 0, i32 0, i32 0 }, ptr addrspacecast (ptr addrspace(1) @1 to ptr), ptr addrspacecast (ptr addrspace(1) @__omp_offloading_54_4234fca_foo_l11_dynamic_environment to ptr) }
@2 = private unnamed_addr addrspace(1) constant %struct.ident_t { i32 0, i32 2050, i32 0, i32 22, ptr addrspacecast (ptr addrspace(1) @0 to ptr) }, align 8
@3 = private unnamed_addr addrspace(1) constant %struct.ident_t { i32 0, i32 514, i32 0, i32 22, ptr addrspacecast (ptr addrspace(1) @0 to ptr) }, align 8

; Function Attrs: alwaysinline norecurse nounwind uwtable
define weak_odr protected amdgpu_kernel void @__omp_offloading_54_4234fca_foo_l11(i64 noundef %N, ptr noundef %V, ptr noalias noundef %dyn_ptr) local_unnamed_addr #0 {
entry:
  %.omp.comb.lb.i = alloca i32, align 4, addrspace(5)
  %.omp.comb.ub.i = alloca i32, align 4, addrspace(5)
  %.omp.stride.i = alloca i32, align 4, addrspace(5)
  %.omp.is_last.i = alloca i32, align 4, addrspace(5)
  %captured_vars_addrs.i = alloca [4 x ptr], align 8, addrspace(5)
  %0 = tail call i32 @__kmpc_target_init(ptr addrspacecast (ptr addrspace(1) @__omp_offloading_54_4234fca_foo_l11_kernel_environment to ptr), ptr %dyn_ptr) #2
  %exec_user_code = icmp eq i32 %0, -1
  br i1 %exec_user_code, label %user_code.entry, label %common.ret

common.ret:                                       ; preds = %entry, %__omp_offloading_54_4234fca_foo_l11_omp_outlined.exit
  ret void

user_code.entry:                                  ; preds = %entry
  %1 = tail call i32 @__kmpc_global_thread_num(ptr addrspacecast (ptr addrspace(1) @1 to ptr)) #2
  %N.casted.sroa.0.0.insert.ext = and i64 %N, 4294967295
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %captured_vars_addrs.i)
  %captured_vars_addrs.ascast.i = addrspacecast ptr addrspace(5) %captured_vars_addrs.i to ptr
  %N.addr.sroa.0.0.extract.trunc.i = trunc i64 %N to i32
  %sub2.i = add nsw i32 %N.addr.sroa.0.0.extract.trunc.i, -1
  %cmp.i = icmp sgt i32 %N.addr.sroa.0.0.extract.trunc.i, 0
  br i1 %cmp.i, label %omp.precond.then.i, label %__omp_offloading_54_4234fca_foo_l11_omp_outlined.exit

omp.precond.then.i:                               ; preds = %user_code.entry
  %.omp.is_last.ascast.i = addrspacecast ptr addrspace(5) %.omp.is_last.i to ptr
  %.omp.stride.ascast.i = addrspacecast ptr addrspace(5) %.omp.stride.i to ptr
  %.omp.comb.ub.ascast.i = addrspacecast ptr addrspace(5) %.omp.comb.ub.i to ptr
  %.omp.comb.lb.ascast.i = addrspacecast ptr addrspace(5) %.omp.comb.lb.i to ptr
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.comb.lb.i) #6, !noalias !16
  store i32 0, ptr addrspace(5) %.omp.comb.lb.i, align 4, !tbaa !19, !noalias !16
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.comb.ub.i) #6, !noalias !16
  store i32 %sub2.i, ptr addrspace(5) %.omp.comb.ub.i, align 4, !tbaa !19, !noalias !16
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.stride.i) #6, !noalias !16
  store i32 1, ptr addrspace(5) %.omp.stride.i, align 4, !tbaa !19, !noalias !16
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.is_last.i) #6, !noalias !16
  store i32 0, ptr addrspace(5) %.omp.is_last.i, align 4, !tbaa !19, !noalias !16
  call void @__kmpc_distribute_static_init_4(ptr addrspacecast (ptr addrspace(1) @2 to ptr), i32 %1, i32 91, ptr %.omp.is_last.ascast.i, ptr %.omp.comb.lb.ascast.i, ptr %.omp.comb.ub.ascast.i, ptr %.omp.stride.ascast.i, i32 1, i32 256) #2, !noalias !16
  %2 = load i32, ptr addrspace(5) %.omp.comb.ub.i, align 4, !tbaa !19, !noalias !16
  %cond.i = call i32 @llvm.smin.i32(i32 %2, i32 %sub2.i)
  store i32 %cond.i, ptr addrspace(5) %.omp.comb.ub.i, align 4, !tbaa !19, !noalias !16
  %.omp.iv.0.i1 = load i32, ptr addrspace(5) %.omp.comb.lb.i, align 4, !tbaa !19, !noalias !16
  %cmp5.i2 = icmp slt i32 %.omp.iv.0.i1, %N.addr.sroa.0.0.extract.trunc.i
  br i1 %cmp5.i2, label %omp.inner.for.body.i.lr.ph, label %omp.loop.exit.i

omp.inner.for.body.i.lr.ph:                       ; preds = %omp.precond.then.i
  %3 = getelementptr inbounds nuw i8, ptr addrspace(5) %captured_vars_addrs.i, i32 8
  %4 = getelementptr inbounds nuw i8, ptr addrspace(5) %captured_vars_addrs.i, i32 16
  %5 = inttoptr i64 %N.casted.sroa.0.0.insert.ext to ptr
  %6 = getelementptr inbounds nuw i8, ptr addrspace(5) %captured_vars_addrs.i, i32 24
  br label %omp.inner.for.body.i

omp.inner.for.body.i:                             ; preds = %omp.inner.for.body.i.lr.ph, %omp.inner.for.body.i
  %.omp.iv.0.i4 = phi i32 [ %.omp.iv.0.i1, %omp.inner.for.body.i.lr.ph ], [ %add7.i, %omp.inner.for.body.i ]
  %storemerge.i3 = phi i32 [ %cond.i, %omp.inner.for.body.i.lr.ph ], [ %cond13.i, %omp.inner.for.body.i ]
  %7 = zext i32 %.omp.iv.0.i4 to i64
  %8 = zext i32 %storemerge.i3 to i64
  %9 = inttoptr i64 %7 to ptr
  store ptr %9, ptr addrspace(5) %captured_vars_addrs.i, align 8, !tbaa !20, !noalias !16
  %10 = inttoptr i64 %8 to ptr
  store ptr %10, ptr addrspace(5) %3, align 8, !tbaa !20, !noalias !16
  store ptr %5, ptr addrspace(5) %4, align 8, !tbaa !20, !noalias !16
  store ptr %V, ptr addrspace(5) %6, align 8, !tbaa !20, !noalias !16
  call void @__kmpc_parallel_60(ptr addrspacecast (ptr addrspace(1) @1 to ptr), i32 %1, i32 1, i32 -1, i32 -1, ptr nonnull @__omp_offloading_54_4234fca_foo_l11_omp_outlined_omp_outlined, ptr null, ptr %captured_vars_addrs.ascast.i, i64 4, i32 0) #2, !noalias !16
  %11 = load i32, ptr addrspace(5) %.omp.stride.i, align 4, !tbaa !19, !noalias !16
  %12 = load i32, ptr addrspace(5) %.omp.comb.lb.i, align 4, !tbaa !19, !noalias !16
  %add7.i = add nsw i32 %12, %11
  store i32 %add7.i, ptr addrspace(5) %.omp.comb.lb.i, align 4, !tbaa !19, !noalias !16
  %13 = load i32, ptr addrspace(5) %.omp.comb.ub.i, align 4, !tbaa !19, !noalias !16
  %add8.i = add nsw i32 %13, %11
  %cond13.i = call i32 @llvm.smin.i32(i32 %add8.i, i32 %sub2.i)
  store i32 %cond13.i, ptr addrspace(5) %.omp.comb.ub.i, align 4, !tbaa !19, !noalias !16
  %cmp5.i = icmp slt i32 %add7.i, %N.addr.sroa.0.0.extract.trunc.i
  br i1 %cmp5.i, label %omp.inner.for.body.i, label %omp.loop.exit.i

omp.loop.exit.i:                                  ; preds = %omp.inner.for.body.i, %omp.precond.then.i
  call void @__kmpc_distribute_static_fini(ptr addrspacecast (ptr addrspace(1) @2 to ptr), i32 %1) #2, !noalias !16
  br label %__omp_offloading_54_4234fca_foo_l11_omp_outlined.exit

__omp_offloading_54_4234fca_foo_l11_omp_outlined.exit: ; preds = %user_code.entry, %omp.loop.exit.i
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %.omp.is_last.i) #2, !noalias !16
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %.omp.stride.i) #2, !noalias !16
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %.omp.comb.ub.i) #2, !noalias !16
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %.omp.comb.lb.i) #2, !noalias !16
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %captured_vars_addrs.i)
  call void @__kmpc_target_deinit() #2
  br label %common.ret
}

declare i32 @__kmpc_target_init(ptr, ptr) local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p5(ptr addrspace(5) captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p5(ptr addrspace(5) captures(none)) #1

; Function Attrs: nounwind
declare void @__kmpc_distribute_static_init_4(ptr, i32, i32, ptr, ptr, ptr, ptr, i32, i32) local_unnamed_addr #2

; Function Attrs: alwaysinline nounwind uwtable
define internal void @__omp_offloading_54_4234fca_foo_l11_omp_outlined_omp_outlined(ptr noalias nofree noundef readonly captures(none) %.global_tid., ptr noalias nofree readnone captures(none) %.bound_tid., i64 noundef %.previous.lb., i64 noundef %.previous.ub., i64 noundef %N, ptr nofree noundef captures(none) %V) #3 {
entry:
  %.omp.lb = alloca i32, align 4, addrspace(5)
  %.omp.ub = alloca i32, align 4, addrspace(5)
  %.omp.stride = alloca i32, align 4, addrspace(5)
  %.omp.is_last = alloca i32, align 4, addrspace(5)
  %N.addr.sroa.0.0.extract.trunc = trunc i64 %N to i32
  %cmp = icmp sgt i32 %N.addr.sroa.0.0.extract.trunc, 0
  br i1 %cmp, label %omp.precond.then, label %omp.precond.end

omp.precond.then:                                 ; preds = %entry
  %.omp.is_last.ascast = addrspacecast ptr addrspace(5) %.omp.is_last to ptr
  %.omp.stride.ascast = addrspacecast ptr addrspace(5) %.omp.stride to ptr
  %.omp.ub.ascast = addrspacecast ptr addrspace(5) %.omp.ub to ptr
  %.omp.lb.ascast = addrspacecast ptr addrspace(5) %.omp.lb to ptr
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.lb) #2
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.ub) #2
  %conv = trunc i64 %.previous.lb. to i32
  %conv3 = trunc i64 %.previous.ub. to i32
  store i32 %conv, ptr addrspace(5) %.omp.lb, align 4, !tbaa !19
  store i32 %conv3, ptr addrspace(5) %.omp.ub, align 4, !tbaa !19
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.stride) #2
  store i32 1, ptr addrspace(5) %.omp.stride, align 4, !tbaa !19
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.is_last) #2
  store i32 0, ptr addrspace(5) %.omp.is_last, align 4, !tbaa !19
  %0 = load i32, ptr %.global_tid., align 4, !tbaa !19
  call void @__kmpc_for_static_init_4(ptr addrspacecast (ptr addrspace(1) @3 to ptr), i32 %0, i32 33, ptr %.omp.is_last.ascast, ptr %.omp.lb.ascast, ptr %.omp.ub.ascast, ptr %.omp.stride.ascast, i32 1, i32 1) #2
  %1 = load i32, ptr addrspace(5) %.omp.lb, align 4, !tbaa !19
  %conv514 = sext i32 %1 to i64
  %cmp6.not15 = icmp ult i64 %.previous.ub., %conv514
  br i1 %cmp6.not15, label %omp.loop.exit, label %omp.inner.for.body.lr.ph

omp.inner.for.body.lr.ph:                         ; preds = %omp.precond.then
  %2 = load i32, ptr addrspace(5) %.omp.stride, align 4, !tbaa !19
  br label %omp.inner.for.body

omp.inner.for.body:                               ; preds = %omp.inner.for.body.lr.ph, %omp.inner.for.body
  %conv517 = phi i64 [ %conv514, %omp.inner.for.body.lr.ph ], [ %conv5, %omp.inner.for.body ]
  %indvars = trunc nsw i64 %conv517 to i32
  %arrayidx = getelementptr inbounds [4 x i8], ptr %V, i64 %conv517
  %3 = load float, ptr %arrayidx, align 4, !tbaa !23
  %inc = fadd float %3, 1.000000e+00
  store float %inc, ptr %arrayidx, align 4, !tbaa !23
  %add8 = add nsw i32 %2, %indvars
  %conv5 = sext i32 %add8 to i64
  %cmp6.not = icmp ult i64 %.previous.ub., %conv5
  br i1 %cmp6.not, label %omp.loop.exit, label %omp.inner.for.body

omp.loop.exit:                                    ; preds = %omp.inner.for.body, %omp.precond.then
  call void @__kmpc_for_static_fini(ptr addrspacecast (ptr addrspace(1) @3 to ptr), i32 %0) #2
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %.omp.is_last) #2
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %.omp.stride) #2
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %.omp.ub) #2
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %.omp.lb) #2
  br label %omp.precond.end

omp.precond.end:                                  ; preds = %omp.loop.exit, %entry
  ret void
}

; Function Attrs: nounwind
declare void @__kmpc_for_static_init_4(ptr, i32, i32, ptr, ptr, ptr, ptr, i32, i32) local_unnamed_addr #2

; Function Attrs: nounwind
declare void @__kmpc_for_static_fini(ptr, i32) local_unnamed_addr #2

; Function Attrs: alwaysinline
declare void @__kmpc_parallel_60(ptr, i32, i32, i32, i32, ptr, ptr, ptr, i64, i32) local_unnamed_addr #4

; Function Attrs: nounwind
declare void @__kmpc_distribute_static_fini(ptr, i32) local_unnamed_addr #2

; Function Attrs: nounwind
declare i32 @__kmpc_global_thread_num(ptr) local_unnamed_addr #2

declare void @__kmpc_target_deinit() local_unnamed_addr

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #5

attributes #0 = { alwaysinline norecurse nounwind uwtable "amdgpu-flat-work-group-size"="1,256" "kernel" "no-trapping-math"="true" "omp_target_thread_limit"="256" "stack-protector-buffer-size"="8" "target-cpu"="gfx90a" "uniform-work-group-size" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nounwind }
attributes #3 = { alwaysinline nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx90a" }
attributes #4 = { alwaysinline }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nounwind memory(readwrite) }

!omp_offload.info = !{!0}
!llvm.module.flags = !{!1, !2, !3, !4, !5, !6, !7}
!llvm.ident = !{!8, !9}
!llvm.errno.tbaa = !{!10}
!opencl.ocl.version = !{!15}

!0 = !{i32 0, i32 84, i32 69423050, !"foo", i32 11, i32 0, i32 0}
!1 = !{i32 1, !"amdhsa_code_object_version", i32 600}
!2 = !{i32 2, !"debugger-tuning", !"gdb"}
!3 = !{i32 7, !"openmp", i32 51}
!4 = !{i32 7, !"openmp-device", i32 51}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"wchar_size", i32 4}
!8 = !{!"clang version 24.0.0git (https://github.com/amad00r/llvm-project.git 6f4196219399a3502cea3beb2d0c8c28b2241649)"}
!9 = !{!"AMD clang version 22.0.0git (https://github.com/RadeonOpenCompute/llvm-project roc-7.2.1 26084 f58b06dce1f9c15707c5f808fd002e18c2accf7e)"}
!10 = !{!11, !12, i64 0}
!11 = !{!"__libc_errno", !12, i64 0}
!12 = !{!"int", !13, i64 0}
!13 = !{!"omnipotent char", !14, i64 0}
!14 = !{!"Simple C/C++ TBAA"}
!15 = !{i32 2, i32 0}
!16 = !{!17}
!17 = distinct !{!17, !18, !"__omp_offloading_54_4234fca_foo_l11_omp_outlined: %.global_tid."}
!18 = distinct !{!18, i1 true, !"__omp_offloading_54_4234fca_foo_l11_omp_outlined"}
!19 = !{!12, !12, i64 0}
!20 = !{!21, !21, i64 0}
!21 = !{!"any p2 pointer", !22, i64 0}
!22 = !{!"any pointer", !13, i64 0}
!23 = !{!24, !24, i64 0}
!24 = !{!"float", !13, i64 0}

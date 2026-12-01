; ModuleID = 'reproducer.3.c'
source_filename = "reproducer.3.c"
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
@__omp_offloading_50_54ababe_main_l2_dynamic_environment = weak_odr protected addrspace(1) global %struct.DynamicEnvironmentTy zeroinitializer
@__omp_offloading_50_54ababe_main_l2_kernel_environment = weak_odr protected addrspace(1) constant %struct.KernelEnvironmentTy { %struct.ConfigurationEnvironmentTy { i8 0, i8 0, i8 2, i32 1, i32 256, i32 0, i32 0, i32 0 }, ptr addrspacecast (ptr addrspace(1) @1 to ptr), ptr addrspacecast (ptr addrspace(1) @__omp_offloading_50_54ababe_main_l2_dynamic_environment to ptr) }
@2 = private unnamed_addr addrspace(1) constant %struct.ident_t { i32 0, i32 2050, i32 0, i32 22, ptr addrspacecast (ptr addrspace(1) @0 to ptr) }, align 8

; Function Attrs: alwaysinline norecurse nounwind uwtable
define weak_odr protected amdgpu_kernel void @__omp_offloading_50_54ababe_main_l2(ptr noalias noundef %dyn_ptr) local_unnamed_addr #0 {
entry:
  %.omp.comb.lb.i = alloca i64, align 8, addrspace(5)
  %.omp.comb.ub.i = alloca i64, align 8, addrspace(5)
  %.omp.stride.i = alloca i64, align 8, addrspace(5)
  %.omp.is_last.i = alloca i32, align 4, addrspace(5)
  %0 = tail call i32 @__kmpc_target_init(ptr addrspacecast (ptr addrspace(1) @__omp_offloading_50_54ababe_main_l2_kernel_environment to ptr), ptr %dyn_ptr) #2
  %exec_user_code = icmp eq i32 %0, -1
  br i1 %exec_user_code, label %user_code.entry, label %common.ret

common.ret:                                       ; preds = %entry, %user_code.entry
  ret void

user_code.entry:                                  ; preds = %entry
  %1 = tail call i32 @__kmpc_global_thread_num(ptr addrspacecast (ptr addrspace(1) @1 to ptr)) #2
  %.omp.comb.lb.ascast.i = addrspacecast ptr addrspace(5) %.omp.comb.lb.i to ptr
  %.omp.comb.ub.ascast.i = addrspacecast ptr addrspace(5) %.omp.comb.ub.i to ptr
  %.omp.stride.ascast.i = addrspacecast ptr addrspace(5) %.omp.stride.i to ptr
  %.omp.is_last.ascast.i = addrspacecast ptr addrspace(5) %.omp.is_last.i to ptr
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.comb.lb.i) #3, !noalias !16
  store i64 0, ptr addrspace(5) %.omp.comb.lb.i, align 8, !tbaa !19, !noalias !16
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.comb.ub.i) #3, !noalias !16
  store i64 -1, ptr addrspace(5) %.omp.comb.ub.i, align 8, !tbaa !19, !noalias !16
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.stride.i) #3, !noalias !16
  store i64 1, ptr addrspace(5) %.omp.stride.i, align 8, !tbaa !19, !noalias !16
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.is_last.i) #3, !noalias !16
  store i32 0, ptr addrspace(5) %.omp.is_last.i, align 4, !tbaa !21, !noalias !16
  call void @__kmpc_distribute_static_init_8u(ptr addrspacecast (ptr addrspace(1) @2 to ptr), i32 %1, i32 91, ptr %.omp.is_last.ascast.i, ptr %.omp.comb.lb.ascast.i, ptr %.omp.comb.ub.ascast.i, ptr %.omp.stride.ascast.i, i64 1, i64 256) #2, !noalias !16
  call void @__kmpc_distribute_static_fini(ptr addrspacecast (ptr addrspace(1) @2 to ptr), i32 %1) #2, !noalias !16
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %.omp.is_last.i) #2, !noalias !16
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %.omp.stride.i) #2, !noalias !16
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %.omp.comb.ub.i) #2, !noalias !16
  call void @llvm.lifetime.end.p5(ptr addrspace(5) %.omp.comb.lb.i) #2, !noalias !16
  call void @__kmpc_target_deinit() #2
  br label %common.ret
}

declare i32 @__kmpc_target_init(ptr, ptr) local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p5(ptr addrspace(5) captures(none)) #1

; Function Attrs: nounwind
declare void @__kmpc_distribute_static_init_8u(ptr, i32, i32, ptr, ptr, ptr, ptr, i64, i64) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p5(ptr addrspace(5) captures(none)) #1

; Function Attrs: nounwind
declare void @__kmpc_distribute_static_fini(ptr, i32) local_unnamed_addr #2

; Function Attrs: nounwind
declare i32 @__kmpc_global_thread_num(ptr) local_unnamed_addr #2

declare void @__kmpc_target_deinit() local_unnamed_addr

attributes #0 = { alwaysinline norecurse nounwind uwtable "amdgpu-flat-work-group-size"="1,256" "kernel" "no-trapping-math"="true" "omp_target_thread_limit"="256" "stack-protector-buffer-size"="8" "target-cpu"="gfx90a" "uniform-work-group-size" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nounwind }
attributes #3 = { nounwind memory(readwrite) }

!omp_offload.info = !{!0}
!llvm.module.flags = !{!1, !2, !3, !4, !5, !6, !7}
!llvm.ident = !{!8, !9}
!llvm.errno.tbaa = !{!10}
!opencl.ocl.version = !{!15}

!0 = !{i32 0, i32 80, i32 88783550, !"main", i32 2, i32 0, i32 0}
!1 = !{i32 1, !"amdhsa_code_object_version", i32 600}
!2 = !{i32 2, !"debugger-tuning", !"gdb"}
!3 = !{i32 7, !"openmp", i32 51}
!4 = !{i32 7, !"openmp-device", i32 51}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"wchar_size", i32 4}
!8 = !{!"clang version 24.0.0git (https://github.com/amad00r/llvm-project.git 830d0133a56b0f0506dcb37881e17b6ba1abf3bb)"}
!9 = !{!"AMD clang version 22.0.0git (https://github.com/RadeonOpenCompute/llvm-project roc-7.2.1 26084 f58b06dce1f9c15707c5f808fd002e18c2accf7e)"}
!10 = !{!11, !12, i64 0}
!11 = !{!"__libc_errno", !12, i64 0}
!12 = !{!"int", !13, i64 0}
!13 = !{!"omnipotent char", !14, i64 0}
!14 = !{!"Simple C/C++ TBAA"}
!15 = !{i32 2, i32 0}
!16 = !{!17}
!17 = distinct !{!17, !18, !"__omp_offloading_50_54ababe_main_l2_omp_outlined: %.global_tid."}
!18 = distinct !{!18, i1 true, !"__omp_offloading_50_54ababe_main_l2_omp_outlined"}
!19 = !{!20, !20, i64 0}
!20 = !{!"long long", !13, i64 0}
!21 = !{!12, !12, i64 0}

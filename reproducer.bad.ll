; ModuleID = 'reproducer.bad.ll'
source_filename = "reproducer.c"
target datalayout = "e-m:e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-p10:32:32-p11:32:32-p12:32:32-p13:32:32-p14:32:32-p15:32:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgpu9.0a-amd-amdhsa"

%struct.ident_t = type { i32, i32, i32, i32, ptr }

@0 = external hidden unnamed_addr addrspace(1) constant %struct.ident_t, align 8

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p5(ptr addrspace(5) captures(none)) #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p5(ptr addrspace(5) captures(none)) #0

; Function Attrs: alwaysinline nounwind uwtable
define hidden void @__omp_offloading_54_4234fca_foo_l11_omp_outlined_omp_outlined(ptr noalias nofree noundef readonly captures(none) %.global_tid., ptr noalias nofree readnone captures(none) %.bound_tid., i64 noundef %.previous.lb., i64 noundef %.previous.ub., i64 noundef %N, ptr nofree noundef captures(none) %V) #1 {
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
  store i32 %conv, ptr addrspace(5) %.omp.lb, align 4, !tbaa !16
  store i32 %conv3, ptr addrspace(5) %.omp.ub, align 4, !tbaa !16
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.stride) #2
  store i32 1, ptr addrspace(5) %.omp.stride, align 4, !tbaa !16
  call void @llvm.lifetime.start.p5(ptr addrspace(5) %.omp.is_last) #2
  store i32 0, ptr addrspace(5) %.omp.is_last, align 4, !tbaa !16
  %0 = load i32, ptr %.global_tid., align 4, !tbaa !16
  call void @__kmpc_for_static_init_4(ptr addrspacecast (ptr addrspace(1) @0 to ptr), i32 %0, i32 33, ptr %.omp.is_last.ascast, ptr %.omp.lb.ascast, ptr %.omp.ub.ascast, ptr %.omp.stride.ascast, i32 1, i32 1) #2
  %1 = load i32, ptr addrspace(5) %.omp.lb, align 4, !tbaa !16
  %conv514 = sext i32 %1 to i64
  %cmp6.not15 = icmp ult i64 %.previous.ub., %conv514
  br i1 %cmp6.not15, label %omp.loop.exit, label %omp.inner.for.body.lr.ph

omp.inner.for.body.lr.ph:                         ; preds = %omp.precond.then
  %2 = load i32, ptr addrspace(5) %.omp.stride, align 4, !tbaa !16
  br label %omp.inner.for.body

omp.inner.for.body:                               ; preds = %omp.inner.for.body, %omp.inner.for.body.lr.ph
  %conv517 = phi i64 [ %conv514, %omp.inner.for.body.lr.ph ], [ %conv5, %omp.inner.for.body ]
  %indvars = trunc nsw i64 %conv517 to i32
  %arrayidx = getelementptr inbounds [4 x i8], ptr %V, i64 %conv517
  %3 = load float, ptr %arrayidx, align 4, !tbaa !17
  %inc = fadd float %3, 1.000000e+00
  store float %inc, ptr %arrayidx, align 4, !tbaa !17
  %add8 = add nsw i32 %2, %indvars
  %conv5 = sext i32 %add8 to i64
  %cmp6.not = icmp ult i64 %.previous.ub., %conv5
  br i1 %cmp6.not, label %omp.loop.exit, label %omp.inner.for.body

omp.loop.exit:                                    ; preds = %omp.inner.for.body, %omp.precond.then
  call void @__kmpc_for_static_fini(ptr addrspacecast (ptr addrspace(1) @0 to ptr), i32 %0) #2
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

attributes #0 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #1 = { alwaysinline nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx90a" }
attributes #2 = { nounwind }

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
!8 = !{!"clang version 24.0.0git (https://github.com/amad00r/llvm-project.git 0ea1c5d05d8e52b4b4bfe25136902bf96acb86d0)"}
!9 = !{!"AMD clang version 22.0.0git (https://github.com/RadeonOpenCompute/llvm-project roc-7.2.1 26084 f58b06dce1f9c15707c5f808fd002e18c2accf7e)"}
!10 = !{!11, !12, i64 0}
!11 = !{!"__libc_errno", !12, i64 0}
!12 = !{!"int", !13, i64 0}
!13 = !{!"omnipotent char", !14, i64 0}
!14 = !{!"Simple C/C++ TBAA"}
!15 = !{i32 2, i32 0}
!16 = !{!12, !12, i64 0}
!17 = !{!18, !18, i64 0}
!18 = !{!"float", !13, i64 0}

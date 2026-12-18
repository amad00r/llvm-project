; REQUIRES: x86-registered-target
; RUN: opt -passes=openmp-vectorize -verify-each -S %s | FileCheck %s

target triple = "x86_64-unknown-linux-gnu"

; The new iteration counts and chunks must not inherit scalar range attributes.
; The scalar call's context is not the original aligned/dereferenceable buffer.
; CHECK-LABEL: define void @worksharing(
; CHECK: call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @body.omp.vector, ptr align 64 dereferenceable(128) %a, i32 %omp.vector.count, i32 32, i32 32, i32 1, i8 0)
; CHECK: call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @body.omp.scalar, ptr %omp.scalar.args, i32 %omp.scalar.count, i32 32, i32 32, i32 1, i8 0)
define void @worksharing(ptr %a, i32 %n) {
  tail call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @body, ptr align 64 dereferenceable(128) %a, i32 range(i32 1, 33) %n, i32 32, i32 range(i32 0, 1) 0, i32 range(i32 0, 1) 0, i8 0), !omp.loop !2
  ret void
}

define internal void @body(i32 range(i32 0, 32) %i, ptr align 64 %a) memory(argmem: readwrite) {
  %p = getelementptr inbounds i32, ptr %a, i32 %i
  %v = load i32, ptr %p, align 4, !range !5, !nontemporal !6
  %sum = add nuw nsw i32 %v, 1
  store i32 %sum, ptr %p, align 4, !nontemporal !6
  ret void
}

; Scalar range metadata cannot simply be copied to a wider load. Retain the
; arithmetic's no-wrap flags and metadata supported by LoopVectorize instead.
; CHECK-LABEL: define internal void @body.omp.vector(i32 %i, ptr align 64 %a)
; CHECK: load <4 x i32>, ptr {{.*}}, align 4, !nontemporal ![[NT:[0-9]+]]{{$}}
; CHECK: add nuw nsw <4 x i32>
; CHECK: store <4 x i32> {{.*}}, ptr {{.*}}, align 4, !nontemporal ![[NT]]{{$}}

; The wrapper loads the original pointer from a context; the body accesses are
; therefore no longer argmem relative to the wrapper's pointer argument.
; CHECK-LABEL: define internal void @body.omp.scalar(i32 %0, ptr %1) {
; CHECK: call void @body(i32 range(i32 0, 32) {{.*}}, ptr align 64 {{.*}})
; CHECK: ret void

declare void @__kmpc_distribute_for_static_loop_4u(ptr, ptr, ptr, i32, i32, i32, i32, i8)
!llvm.module.flags = !{!0, !1}
!0 = !{i32 7, !"openmp", i32 51}
!1 = !{i32 7, !"openmp-device", i32 51}
!2 = !{!3, !4}
!3 = !{!"omp.loop.schedule.redistributable"}
!4 = !{!"omp.loop.dist_schedule.redistributable"}
!5 = !{i32 0, i32 100}
!6 = !{i32 1}

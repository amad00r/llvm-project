; REQUIRES: x86-registered-target
; RUN: opt -passes=openmp-vectorize -verify-each -S %s | FileCheck %s

target triple = "x86_64-unknown-linux-gnu"

define void @worksharing(ptr %a) {
  call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @strided, ptr %a, i32 16, i32 32, i32 0, i32 0, i8 0), !omp.loop !2
  call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @uniform_store, ptr %a, i32 16, i32 32, i32 0, i32 0, i8 0), !omp.loop !2
  ret void
}

define internal void @strided(i32 %i, ptr %a) {
  %twice = shl i32 %i, 1
  %p = getelementptr float, ptr %a, i32 %twice
  %v = load float, ptr %p, align 4
  %negative = fcmp olt float %v, 0.0
  %neg = fneg fast float %v
  %abs = select i1 %negative, float %neg, float %v
  %frozen = freeze float %abs
  store float %frozen, ptr %p, align 4
  ret void
}

; Under the current legality stubs, preserve the last scalar lane's store for
; a uniform address rather than emitting overlapping scatter lanes.
define internal void @uniform_store(i32 %i, ptr %a) {
  store i32 %i, ptr %a, align 4
  ret void
}

; Unsupported code generation and VF=1 must not change the call or create a
; partially vectorized callback.
; CHECK-LABEL: define void @unchanged(
; CHECK-NEXT: call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @has_call, ptr %a, i32 16, i32 32, i32 0, i32 0, i8 0)
; CHECK-NEXT: call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @wide_element, ptr %a, i32 16, i32 32, i32 0, i32 0, i8 0)
; CHECK-NEXT: call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @wrong_signature, ptr %a, i32 16, i32 32, i32 0, i32 0, i8 0)
; CHECK-NEXT: ret void
define void @unchanged(ptr %a) {
  call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @has_call, ptr %a, i32 16, i32 32, i32 0, i32 0, i8 0), !omp.loop !2
  call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @wide_element, ptr %a, i32 16, i32 32, i32 0, i32 0, i8 0), !omp.loop !2
  call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @wrong_signature, ptr %a, i32 16, i32 32, i32 0, i32 0, i8 0), !omp.loop !2
  ret void
}

define internal void @has_call(i32 %i, ptr %a) {
  %v = call i32 @unknown(i32 %i)
  %p = getelementptr i32, ptr %a, i32 %i
  store i32 %v, ptr %p, align 4
  ret void
}

define internal void @wide_element(i32 %i, ptr %a) {
  %p = getelementptr i128, ptr %a, i32 %i
  %v = load i128, ptr %p, align 16
  %sum = add i128 %v, 1
  store i128 %sum, ptr %p, align 16
  ret void
}

define internal void @wrong_signature() {
  ret void
}

; CHECK-LABEL: define internal void @strided.omp.vector(
; CHECK: shl <4 x i32>
; CHECK: getelementptr [4 x i8], ptr %a, <4 x i64>
; CHECK: call <4 x float> @llvm.masked.gather
; CHECK: fcmp olt <4 x float>
; CHECK: fneg fast <4 x float>
; CHECK: select <4 x i1> {{.*}}, <4 x float> {{.*}}, <4 x float>
; CHECK: freeze <4 x float>
; CHECK: call void @llvm.masked.scatter
; CHECK: ret void

; CHECK-LABEL: define internal void @uniform_store.omp.vector(
; CHECK-NEXT: %omp.vector.base = mul i32 %i, 4
; CHECK-NEXT: store i32 %omp.vector.base, ptr %a, align 4
; CHECK-NEXT: [[I1:%.*]] = add i32 %omp.vector.base, 1
; CHECK-NEXT: store i32 [[I1]], ptr %a, align 4
; CHECK-NEXT: [[I2:%.*]] = add i32 %omp.vector.base, 2
; CHECK-NEXT: store i32 [[I2]], ptr %a, align 4
; CHECK-NEXT: [[I3:%.*]] = add i32 %omp.vector.base, 3
; CHECK-NEXT: store i32 [[I3]], ptr %a, align 4
; CHECK: ret void
; CHECK-NOT: define {{.*}} @has_call.omp
; CHECK-NOT: define {{.*}} @wide_element.omp
; CHECK-NOT: define {{.*}} @wrong_signature.omp

declare i32 @unknown(i32)
declare void @__kmpc_distribute_for_static_loop_4u(ptr, ptr, ptr, i32, i32, i32, i32, i8)
!llvm.module.flags = !{!0, !1}
!0 = !{i32 7, !"openmp", i32 51}
!1 = !{i32 7, !"openmp-device", i32 51}
!2 = !{!3, !4}
!3 = !{!"omp.loop.schedule.redistributable"}
!4 = !{!"omp.loop.dist_schedule.redistributable"}

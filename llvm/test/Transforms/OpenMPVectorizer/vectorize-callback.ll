; REQUIRES: x86-registered-target
; RUN: opt -passes=openmp-vectorize -verify-each -S < %s -o %t
; RUN: FileCheck %s < %t
; RUN: opt -passes=openmp-vectorize -verify-each -S < %t -o %t.twice
; RUN: diff %t %t.twice
; RUN: opt -passes=openmp-vectorize -mattr=+avx2 -verify-each -S %s | FileCheck %s --check-prefix=AVX

target triple = "x86_64-unknown-linux-gnu"

; Full vector groups and a separate scalar worksharing call. Both reuse the
; supplied thread count, including when it is not a constant.
; CHECK-LABEL: define void @dynamic(
; CHECK: %omp.scalar.args = alloca { ptr, i32 }
; CHECK: %omp.vector.count = udiv i32 %n, 4
; CHECK: %omp.scalar.count = urem i32 %n, 4
; CHECK: call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @body.omp.vector, ptr %args, i32 %omp.vector.count, i32 %threads, i32 %threads, i32 1, i8 0), !omp.loop ![[DONE:[0-9]+]]
; CHECK: store ptr %args,
; CHECK: %omp.scalar.offset = mul i32 %omp.vector.count, 4
; CHECK: store i32 %omp.scalar.offset,
; CHECK: call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @body.omp.scalar, ptr %omp.scalar.args, i32 %omp.scalar.count, i32 %threads, i32 %threads, i32 1, i8 0), !omp.loop ![[DONE]]
; AVX-LABEL: define void @dynamic(
; AVX: %omp.vector.count = udiv i32 %n, 8
; AVX: %omp.scalar.count = urem i32 %n, 8
define void @dynamic(ptr %args, i32 %n, i32 %threads) {
  call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @body, ptr %args, i32 %n, i32 %threads, i32 0, i32 0, i8 0), !omp.loop !2
  ret void
}

; No context or epilogue is needed for an exactly divisible count. Sharing a
; callback with another call must not mutate the scalar callback itself.
; CHECK-LABEL: define void @divisible(
; CHECK-NOT: alloca
; CHECK: call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr @body.omp.vector{{[.0-9]*}}, ptr %args, i32 16, i32 32, i32 32, i32 1, i8 0)
; CHECK-NEXT: ret void
define void @divisible(ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr @body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 1), !omp.loop !2
  ret void
}

; CHECK-LABEL: define void @short(
; CHECK: call void @__kmpc_distribute_for_static_loop_4u({{.*}}i32 0, i32 32, i32 32, i32 1, i8 0)
; CHECK: store i32 0,
; CHECK: call void @__kmpc_distribute_for_static_loop_4u({{.*}}i32 3, i32 32, i32 32, i32 1, i8 0)
define void @short(ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @body, ptr %args, i32 3, i32 32, i32 0, i32 0, i8 0), !omp.loop !2
  ret void
}

; CHECK-LABEL: define void @wide_index(
; CHECK: %omp.vector.count = udiv i64 %n, 4
; CHECK: %omp.scalar.count = urem i64 %n, 4
; CHECK: call void @__kmpc_distribute_for_static_loop_8u({{.*}}i64 %omp.vector.count, i64 %threads, i64 %threads, i64 1, i8 0)
; CHECK: call void @__kmpc_distribute_for_static_loop_8u({{.*}}i64 %omp.scalar.count, i64 %threads, i64 %threads, i64 1, i8 0)
define void @wide_index(ptr %args, i64 %n, i64 %threads) {
  call void @__kmpc_distribute_for_static_loop_8u(ptr null, ptr @body64, ptr %args, i64 %n, i64 %threads, i64 0, i64 0, i8 0), !omp.loop !2
  ret void
}

; The widest data type bounds the factor.
; CHECK-LABEL: define void @mixed_widths(
; CHECK: call void @__kmpc_distribute_for_static_loop_8({{.*}}i64 8, i64 32, i64 32, i64 1, i8 0)
; AVX-LABEL: define void @mixed_widths(
; AVX: call void @__kmpc_distribute_for_static_loop_8({{.*}}i64 4, i64 32, i64 32, i64 1, i8 0)
define void @mixed_widths(ptr %args) {
  call void @__kmpc_distribute_for_static_loop_8(ptr null, ptr @mixed, ptr %args, i64 16, i64 32, i64 0, i64 0, i8 0), !omp.loop !2
  ret void
}

; CHECK-LABEL: define void @scalar_call(
; CHECK-NEXT: call void @body(i32 %i, ptr %args)
; CHECK-NEXT: ret void
define void @scalar_call(i32 %i, ptr %args) {
  call void @body(i32 %i, ptr %args)
  ret void
}

; CHECK-LABEL: define internal void @body(
; CHECK: %p = getelementptr float, ptr %a, i32 %i
; CHECK: %v = load float, ptr %p, align 4
; CHECK: %inc = fadd float %v, 1.000000e+00
; CHECK: store float %inc, ptr %p, align 4
define internal void @body(i32 %i, ptr %args) {
  %a = load ptr, ptr %args, align 8
  %p = getelementptr float, ptr %a, i32 %i
  %v = load float, ptr %p, align 4
  %inc = fadd float %v, 1.0
  store float %inc, ptr %p, align 4
  ret void
}

define internal void @body64(i64 %i, ptr %a) {
  %p = getelementptr i32, ptr %a, i64 %i
  %v = load i32, ptr %p, align 4
  %inc = add nsw i32 %v, 1
  store i32 %inc, ptr %p, align 4
  ret void
}

define internal void @mixed(i64 %i, ptr %a) {
  %p = getelementptr double, ptr %a, i64 %i
  %v = load double, ptr %p, align 8
  %f = fptrunc double %v to float
  %sum = fadd float %f, 1.0
  %d = fpext float %sum to double
  store double %d, ptr %p, align 8
  ret void
}

; CHECK-LABEL: define internal void @body.omp.vector(
; CHECK: %omp.vector.base = mul i32 %i, 4
; CHECK-NOT: %omp.indices =
; CHECK: load ptr, ptr %args, align 8
; CHECK: [[INDEX:%.*]] = sext i32 %omp.vector.base to i64
; CHECK: [[PTR:%.*]] = getelementptr [4 x i8], ptr {{.*}}, i64 [[INDEX]]
; CHECK: load <4 x float>, ptr [[PTR]], align 4
; CHECK: fadd <4 x float> {{.*}}, splat (float 1.000000e+00)
; CHECK: store <4 x float> {{.*}}, ptr [[PTR]], align 4
; CHECK: ret void
; CHECK-LABEL: define internal void @body.omp.scalar(
; CHECK: load ptr,
; CHECK: [[BASE:%.*]] = load i32,
; CHECK: [[INDEX:%.*]] = add i32 %0, [[BASE]]
; CHECK: call void @body(i32 [[INDEX]], ptr {{.*}})
; CHECK: ret void
; AVX-LABEL: define internal void @body.omp.vector(
; AVX: %omp.vector.base = mul i32 %i, 8
; AVX: load <8 x float>
; AVX: fadd <8 x float>
; AVX: store <8 x float>

; CHECK: ![[DONE]] = !{!3, !4, ![[VECTORIZED:[0-9]+]]}
; CHECK: ![[VECTORIZED]] = !{!"omp.loop.isvectorized"}

declare void @__kmpc_distribute_for_static_loop_4(ptr, ptr, ptr, i32, i32, i32, i32, i8)
declare void @__kmpc_distribute_for_static_loop_4u(ptr, ptr, ptr, i32, i32, i32, i32, i8)
declare void @__kmpc_distribute_for_static_loop_8(ptr, ptr, ptr, i64, i64, i64, i64, i8)
declare void @__kmpc_distribute_for_static_loop_8u(ptr, ptr, ptr, i64, i64, i64, i64, i8)

!llvm.module.flags = !{!0, !1}
!0 = !{i32 7, !"openmp", i32 51}
!1 = !{i32 7, !"openmp-device", i32 51}
!2 = !{!3, !4}
!3 = !{!"omp.loop.schedule.redistributable"}
!4 = !{!"omp.loop.dist_schedule.redistributable"}

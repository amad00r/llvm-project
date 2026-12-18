; REQUIRES: x86-registered-target
; RUN: opt -passes=openmp-vectorize -verify-each -S %s | FileCheck %s

target triple = "x86_64-unknown-linux-gnu"

define void @worksharing(ptr %a) {
  call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @private_indices, ptr %a, i32 16, i32 32, i32 0, i32 0, i8 0), !omp.loop !2
  call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @index_data, ptr %a, i32 16, i32 32, i32 0, i32 0, i8 0), !omp.loop !2
  call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @mixed_access, ptr %a, i32 16, i32 32, i32 0, i32 0, i8 0), !omp.loop !2
  ret void
}

define internal void @private_indices(i32 %i, ptr %args) {
  %counter = load ptr, ptr %args
  %slot = getelementptr ptr, ptr %args, i64 1
  %a = load ptr, ptr %slot
  store i32 %i, ptr %counter
  %idx = sext i32 %i to i64
  %p = getelementptr double, ptr %a, i64 %idx
  %v = load double, ptr %p, align 8
  %inc = fadd double %v, 1.0
  store double %inc, ptr %p, align 8
  ret void
}

; Check that the entire callback avoids vector index construction/extraction
; while still using vector arithmetic and memory operations.
; CHECK-LABEL: define internal void @private_indices.omp.vector(
; CHECK-NOT: insertelement
; CHECK-NOT: shufflevector
; CHECK-NOT: extractelement
; CHECK: store i32 %omp.vector.base, ptr [[COUNTER:%.*]]
; CHECK-NEXT: [[LAST:%.*]] = add i32 %omp.vector.base, 1
; CHECK-NEXT: store i32 [[LAST]], ptr [[COUNTER]]
; CHECK-NEXT: [[IDX:%.*]] = sext i32 %omp.vector.base to i64
; CHECK-NEXT: [[P:%.*]] = getelementptr [8 x i8], ptr {{.*}}, i64 [[IDX]]
; CHECK-NEXT: [[V:%.*]] = load <2 x double>, ptr [[P]], align 8
; CHECK-NEXT: [[INC:%.*]] = fadd <2 x double> [[V]], splat (double 1.000000e+00)
; CHECK-NEXT: store <2 x double> [[INC]], ptr [[P]], align 8
; CHECK-NEXT: ret void

; The extended index is also stored as data, so its vector form remains needed.
define internal void @index_data(i32 %i, ptr %a) {
  %idx = zext i32 %i to i64
  %p = getelementptr inbounds i64, ptr %a, i64 %idx
  store i64 %idx, ptr %p, align 8
  ret void
}

; The same pointer is consecutive for i32 but strided for i16. Keep the vector
; pointer for the gather, and share one scalar address between load and store.
define internal void @mixed_access(i32 %i, ptr %a) {
  %p = getelementptr i32, ptr %a, i32 %i
  %v = load i32, ptr %p, align 4
  %half = load i16, ptr %p, align 2
  %ext = zext i16 %half to i32
  %sum = add i32 %v, %ext
  store i32 %sum, ptr %p, align 4
  ret void
}

; CHECK-LABEL: define internal void @index_data.omp.vector(
; CHECK: %omp.vector.base = mul i32 %i, 2
; CHECK: %omp.indices = add <2 x i32>
; CHECK: [[DATA:%.*]] = zext <2 x i32> %omp.indices to <2 x i64>
; CHECK: [[INDEX:%.*]] = zext i32 %omp.vector.base to i64
; CHECK: [[PTR:%.*]] = getelementptr inbounds [8 x i8], ptr %a, i64 [[INDEX]]
; CHECK-NEXT: store <2 x i64> [[DATA]], ptr [[PTR]], align 8
; CHECK-NEXT: ret void

; CHECK-LABEL: define internal void @mixed_access.omp.vector(
; CHECK: [[VPTR:%.*]] = getelementptr [4 x i8], ptr %a, <4 x i64>
; CHECK: [[INDEX:%.*]] = sext i32 %omp.vector.base to i64
; CHECK: [[PTR:%.*]] = getelementptr [4 x i8], ptr %a, i64 [[INDEX]]
; CHECK-NEXT: [[V:%.*]] = load <4 x i32>, ptr [[PTR]], align 4
; CHECK: call <4 x i16> @llvm.masked.gather{{.*}}(<4 x ptr> align 2 [[VPTR]],
; CHECK: add <4 x i32> [[V]],
; CHECK-NEXT: store <4 x i32> {{.*}}, ptr [[PTR]], align 4
; CHECK-NEXT: ret void

declare void @__kmpc_distribute_for_static_loop_4u(ptr, ptr, ptr, i32, i32, i32, i32, i8)
!llvm.module.flags = !{!0, !1}
!0 = !{i32 7, !"openmp", i32 51}
!1 = !{i32 7, !"openmp-device", i32 51}
!2 = !{!3, !4}
!3 = !{!"omp.loop.schedule.redistributable"}
!4 = !{!"omp.loop.dist_schedule.redistributable"}

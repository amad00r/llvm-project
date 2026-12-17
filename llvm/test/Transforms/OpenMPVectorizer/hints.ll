; REQUIRES: asserts, x86-registered-target
; RUN: opt -passes=openmp-vectorize -debug-only=openmp-vectorize -verify-each -disable-output %s 2>&1 | FileCheck %s
; RUN: opt -passes=openmp-vectorize -S %s -o %t.hints
; RUN: opt -passes=no-op-module -S %s -o %t.original
; RUN: diff %t.original %t.hints

target triple = "x86_64-unknown-linux-gnu"

; The supported markers have no arguments and are independent of each other.
; Hints are grouped under omp.loop without a self-reference.

declare void @__kmpc_distribute_for_static_loop_4(ptr, ptr, ptr, i32, i32, i32, i32, i8)

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'unspecified'
; CHECK-NEXT: OpenMPVectorizer: Hints: schedule-redistributable=0 dist-schedule-redistributable=0 already-vectorized=0
define void @unspecified(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0)
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'schedule'
; CHECK-NEXT: OpenMPVectorizer: Hints: schedule-redistributable=1 dist-schedule-redistributable=0 already-vectorized=0
define void @schedule(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !1
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'dist_schedule'
; CHECK-NEXT: OpenMPVectorizer: Hints: schedule-redistributable=0 dist-schedule-redistributable=1 already-vectorized=0
define void @dist_schedule(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !2
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'both'
; CHECK-NEXT: OpenMPVectorizer: Hints: schedule-redistributable=1 dist-schedule-redistributable=1 already-vectorized=0
define void @both(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !3
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'duplicates'
; CHECK-NEXT: OpenMPVectorizer: Hints: schedule-redistributable=1 dist-schedule-redistributable=1 already-vectorized=0
define void @duplicates(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !4
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'bare_tags'
; CHECK-NEXT: OpenMPVectorizer: Hints: schedule-redistributable=1 dist-schedule-redistributable=1 already-vectorized=0
define void @bare_tags(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !7
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'already_vectorized'
; CHECK-NEXT: OpenMPVectorizer: Hints: schedule-redistributable=1 dist-schedule-redistributable=1 already-vectorized=1
define void @already_vectorized(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !9
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'empty_group'
; CHECK-NEXT: OpenMPVectorizer: Hints: schedule-redistributable=0 dist-schedule-redistributable=0 already-vectorized=0
define void @empty_group(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !11
  ret void
}

!llvm.module.flags = !{!200, !201}
!200 = !{i32 7, !"openmp", i32 51}
!201 = !{i32 7, !"openmp-device", i32 51}

!1 = !{!100}
!2 = !{!101}
!3 = !{!100, !101}
!4 = !{!100, !100, !101, !101}
!7 = !{!"omp.loop.schedule.redistributable", !"omp.loop.dist_schedule.redistributable"}
!9 = !{!100, !101, !102}
!11 = !{}

!100 = !{!"omp.loop.schedule.redistributable"}
!101 = !{!"omp.loop.dist_schedule.redistributable"}
!102 = !{!"omp.loop.isvectorized"}

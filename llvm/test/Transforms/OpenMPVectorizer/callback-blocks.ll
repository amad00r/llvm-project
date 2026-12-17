; REQUIRES: asserts, x86-registered-target
; RUN: opt -passes=openmp-vectorize -debug-only=openmp-vectorize -verify-each -disable-output %s 2>&1 | FileCheck %s

target triple = "x86_64-unknown-linux-gnu"

; Accept only a single returning block.
; Extra blocks, conditional control flow, and unavailable bodies are rejected.

declare void @__kmpc_distribute_for_static_loop_4(ptr, ptr, ptr, i32, i32, i32, i32, i8)
declare void @external_body(i32, ptr)

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'single_block'
; CHECK: OpenMPVectorizer: Callback has exactly one block ending in a return instruction; control flow is supported.
define void @single_block(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr @single, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !0
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'entry_and_exit'
; CHECK-NOT: OpenMPVectorizer: Callback has exactly one block ending in a return instruction; control flow is supported.
; CHECK: OpenMPVectorizer: Expected exactly one callback block, but found 2.
; CHECK: LV: Not vectorizing: Cannot prove legality.
define void @entry_and_exit(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr @two_blocks, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !0
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'extra_blocks'
; CHECK-NOT: OpenMPVectorizer: Callback has exactly one block ending in a return instruction; control flow is supported.
; CHECK: OpenMPVectorizer: Expected exactly one callback block, but found 3.
; CHECK: LV: Not vectorizing: Cannot prove legality.
define void @extra_blocks(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr @three_blocks, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !0
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'conditional'
; CHECK-NOT: OpenMPVectorizer: Callback has exactly one block ending in a return instruction; control flow is supported.
; CHECK: OpenMPVectorizer: Expected exactly one callback block, but found 2.
; CHECK: LV: Not vectorizing: Cannot prove legality.
define void @conditional(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr @conditional_body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !0
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'no_return'
; CHECK-NOT: OpenMPVectorizer: Callback has exactly one block ending in a return instruction; control flow is supported.
; CHECK: OpenMPVectorizer: Expected callback block to end in a return instruction.
; CHECK: LV: Not vectorizing: Cannot prove legality.
define void @no_return(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr @no_return_body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !0
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'declaration'
; CHECK-NOT: OpenMPVectorizer: Callback has exactly one block ending in a return instruction; control flow is supported.
; CHECK: LV: Not vectorizing: Cannot prove legality.
define void @declaration(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr @external_body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !0
  ret void
}

; CHECK-LABEL: OpenMPVectorizer: Checking worksharing loop in 'indirect'
; CHECK-NOT: OpenMPVectorizer: Callback has exactly one block ending in a return instruction; control flow is supported.
; CHECK: LV: Not vectorizing: Cannot prove legality.
define void @indirect(ptr %body, ptr %args) {
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !omp.loop !0
  ret void
}

define void @single(i32 %iv, ptr %args) {
entry:
  store i32 %iv, ptr %args
  ret void
}

define void @two_blocks(i32 %iv, ptr %args) {
entry:
  store i32 %iv, ptr %args
  br label %exit
exit:
  ret void
}

define void @three_blocks(i32 %iv, ptr %args) {
entry:
  br label %body
body:
  store i32 %iv, ptr %args
  br label %exit
exit:
  ret void
}

; Even two blocks can contain control flow requiring additional analysis.
define void @conditional_body(i32 %iv, ptr %args) {
entry:
  br label %body
body:
  %continue = icmp ne i32 %iv, 0
  br i1 %continue, label %body, label %body
}

define void @no_return_body(i32 %iv, ptr %args) {
entry:
  unreachable
}

!llvm.module.flags = !{!3, !4}
!3 = !{i32 7, !"openmp", i32 51}
!4 = !{i32 7, !"openmp-device", i32 51}
!0 = !{!1, !2}
!1 = !{!"omp.loop.schedule.redistributable"}
!2 = !{!"omp.loop.dist_schedule.redistributable"}

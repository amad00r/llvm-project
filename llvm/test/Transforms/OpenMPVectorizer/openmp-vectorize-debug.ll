; REQUIRES: asserts, x86-registered-target
; RUN: opt -passes=openmp-vectorize -debug-only=openmp-vectorize -disable-output %S/openmp-vectorize.ll 2>&1 | FileCheck %s --implicit-check-not="OpenMPVectorizer: Checking worksharing loop"
; RUN: opt -passes=openmp-vectorize -debug-only=openmp-vectorize -verify-each -disable-output %s 2>&1 | FileCheck %s --check-prefix=EMPTY --allow-empty
; RUN: opt -vectorize-openmp=false -passes=openmp-vectorize -debug-only=openmp-vectorize -disable-output %S/openmp-vectorize.ll 2>&1 | FileCheck %s --check-prefix=DISABLED --allow-empty

; Explicit invocation runs by default; the internal flag can disable it.
; DISABLED-NOT: OpenMPVectorizer: Checking worksharing loop

; Each supported runtime call is processed exactly once. Other runtime calls,
; indirect calls, similarly named functions, non-callee uses, and calls with
; operand bundles are ignored. Locations fall back to the module identifier
; when the call has no debug location.
; CHECK: OpenMPVectorizer: Checking worksharing loop in 'worksharing' using '__kmpc_distribute_for_static_loop_4' from worksharing-loops.c:4:3{{$}}
; CHECK: OpenMPVectorizer: Checking worksharing loop in 'worksharing' using '__kmpc_distribute_for_static_loop_4u' from worksharing-loops.c:5{{$}}
; CHECK: OpenMPVectorizer: Checking worksharing loop in 'worksharing' using '__kmpc_distribute_for_static_loop_8' from worksharing-loops.c:6:3{{$}}
; CHECK: OpenMPVectorizer: Checking worksharing loop in 'worksharing' using '__kmpc_distribute_for_static_loop_8u' from {{.*}}openmp-vectorize.ll{{$}}

; A runtime name with the wrong return type must not be recognized.
; EMPTY-NOT: OpenMPVectorizer: Checking worksharing loop
define void @unrelated() {
  %r = call i32 @__kmpc_distribute_for_static_loop_4(ptr null, ptr null, ptr null, i32 64, i32 32, i32 0, i32 0, i8 0)
  ret void
}

declare i32 @__kmpc_distribute_for_static_loop_4(ptr, ptr, ptr, i32, i32, i32, i32, i8)

!llvm.module.flags = !{!0, !1}
!0 = !{i32 7, !"openmp", i32 51}
!1 = !{i32 7, !"openmp-device", i32 51}

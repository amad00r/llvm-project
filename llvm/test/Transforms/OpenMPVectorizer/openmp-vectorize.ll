; REQUIRES: x86-registered-target
; RUN: opt -passes=openmp-vectorize -verify-each -S %s -o %t.vectorized
; RUN: opt -passes=no-op-module -S %s -o %t.original
; RUN: diff %t.original %t.vectorized
; RUN: opt -passes='module(openmp-vectorize)' -verify-each -S %s -o %t.module
; RUN: diff %t.original %t.module
; RUN: opt -passes='module(openmp-vectorize)' -print-pipeline-passes -disable-output %s | FileCheck %s --check-prefix=PIPELINE
; PIPELINE: openmp-vectorize

target triple = "x86_64-unknown-linux-gnu"

; The scaffold discovers worksharing calls without modifying any IR or
; requiring explicit CFG loops in an OpenMP device module.
define void @worksharing(ptr %body, ptr %args, ptr %indirect) !dbg !4 {
entry:
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !dbg !6
  call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0), !dbg !7
  call void @__kmpc_distribute_for_static_loop_8(ptr null, ptr %body, ptr %args, i64 64, i64 32, i64 0, i64 0, i8 0), !dbg !8
  call void @__kmpc_distribute_for_static_loop_8u(ptr null, ptr %body, ptr %args, i64 64, i64 32, i64 0, i64 0, i8 0)
  call void @__kmpc_for_static_loop_4(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0)
  call void @__kmpc_distribute_for_static_loop_4_extra()
  call void @consume(ptr @__kmpc_distribute_for_static_loop_4)
  ; Calls with operand bundles are excluded.
  call void @__kmpc_distribute_for_static_loop_4(ptr null, ptr %body, ptr %args, i32 64, i32 32, i32 0, i32 0, i8 0) [ "deopt"(i32 0) ]
  call void %indirect()
  ret void
}

@runtime_address = global ptr @__kmpc_distribute_for_static_loop_4

declare void @__kmpc_distribute_for_static_loop_4(ptr, ptr, ptr, i32, i32, i32, i32, i8)
declare void @__kmpc_distribute_for_static_loop_4u(ptr, ptr, ptr, i32, i32, i32, i32, i8)
declare void @__kmpc_distribute_for_static_loop_8(ptr, ptr, ptr, i64, i64, i64, i64, i8)
declare void @__kmpc_distribute_for_static_loop_8u(ptr, ptr, ptr, i64, i64, i64, i64, i8)
declare void @__kmpc_for_static_loop_4(ptr, ptr, ptr, i32, i32, i32, i32)
declare void @__kmpc_distribute_for_static_loop_4_extra()
declare void @consume(ptr)

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!3, !9, !10}
!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "test", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "worksharing-loops.c", directory: "/")
!2 = !{}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = distinct !DISubprogram(name: "worksharing", scope: !1, file: !1, line: 1, type: !5, scopeLine: 1, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!5 = !DISubroutineType(types: !2)
!6 = !DILocation(line: 4, column: 3, scope: !4)
!7 = !DILocation(line: 5, scope: !4)
!8 = !DILocation(line: 6, column: 3, scope: !4)

!9 = !{i32 7, !"openmp", i32 51}
!10 = !{i32 7, !"openmp-device", i32 51}

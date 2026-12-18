; REQUIRES: amdgpu-registered-target
; RUN: opt -passes=openmp-vectorize -mtriple=amdgcn-amd-amdhsa -mcpu=gfx90a -verify-each -S %S/vectorize-callback.ll | FileCheck %s
; RUN: opt -passes=openmp-vectorize -mtriple=amdgcn-amd-amdhsa -mcpu=gfx900 -verify-each -S %S/vectorize-callback.ll | FileCheck %s --check-prefix=SCALAR

; Packed FP32 instructions limit gfx90a to VF=2. The scalar context uses the
; target's alloca address space and is cast to the runtime's generic pointer.
; CHECK-LABEL: define void @dynamic(
; CHECK: %omp.scalar.args = alloca { ptr, i32 }, align 8, addrspace(5)
; CHECK: %omp.vector.count = udiv i32 %n, 2
; CHECK: %omp.scalar.count = urem i32 %n, 2
; CHECK: call void @__kmpc_distribute_for_static_loop_4u({{.*}}i32 %omp.vector.count, i32 %threads, i32 %threads, i32 1, i8 0)
; CHECK: [[CONTEXT:%.*]] = addrspacecast ptr addrspace(5) %omp.scalar.args to ptr
; CHECK: call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @body.omp.scalar, ptr [[CONTEXT]], i32 %omp.scalar.count, i32 %threads, i32 %threads, i32 1, i8 0)
; CHECK-LABEL: define internal void @body.omp.vector(
; CHECK: %omp.vector.base = mul i32 %i, 2
; CHECK: load <2 x float>
; CHECK: fadd <2 x float>
; CHECK: store <2 x float>

; gfx900 cannot pack FP32 operations, so VF=1 leaves the original loop alone.
; SCALAR-LABEL: define void @dynamic(
; SCALAR-NEXT: call void @__kmpc_distribute_for_static_loop_4u(ptr null, ptr @body, ptr %args, i32 %n, i32 %threads, i32 0, i32 0, i8 0)
; SCALAR-NEXT: ret void
; SCALAR-NOT: define {{.*}} @body.omp.vector

// REQUIRES: amdgpu-registered-target
// RUN: %clang_cc1 -verify -fopenmp -triple x86_64-unknown-linux-gnu -fopenmp-targets=amdgcn-amd-amdhsa -emit-llvm-bc %s -o %t-host.bc
// RUN: %clang_cc1 -verify -fopenmp -triple amdgcn-amd-amdhsa -fopenmp-is-target-device -fopenmp-host-ir-file-path %t-host.bc -emit-llvm %s -o - | FileCheck %s --check-prefix=IMPLICIT
// RUN: %clang_cc1 -verify -fopenmp -triple amdgcn-amd-amdhsa -fopenmp-is-target-device -fopenmp-host-ir-file-path %t-host.bc -fopenmp-assume-teams-oversubscription -fopenmp-assume-threads-oversubscription -emit-llvm %s -o - | FileCheck %s --check-prefix=IMPLICIT
// RUN: %clang_cc1 -verify -fopenmp -triple x86_64-unknown-linux-gnu -fopenmp-targets=amdgcn-amd-amdhsa -DNON_SIMPLE -emit-llvm-bc %s -o %t-explicit-host.bc
// RUN: %clang_cc1 -verify -fopenmp -triple amdgcn-amd-amdhsa -fopenmp-is-target-device -fopenmp-host-ir-file-path %t-explicit-host.bc -DNON_SIMPLE -emit-llvm %s -o - | FileCheck %s --check-prefix=NON_SIMPLE --implicit-check-not='!omp.loop'
// RUN: %clang_cc1 -verify -fopenmp -triple amdgcn-amd-amdhsa -fopenmp-is-target-device -fopenmp-host-ir-file-path %t-explicit-host.bc -DNON_SIMPLE -fopenmp-assume-teams-oversubscription -fopenmp-assume-threads-oversubscription -emit-llvm %s -o - | FileCheck %s --check-prefix=NON_SIMPLE --implicit-check-not='!omp.loop'

// expected-no-diagnostics

extern "C" {
#ifndef NON_SIMPLE

// Both grid-stride and one-iteration-per-thread lowering must preserve the
// markers through deferred outlining. They belong to the runtime call, in a
// non-self-referential !omp.loop list, rather than to a CFG loop or callback.
// IMPLICIT-LABEL: define {{.*}} @__omp_offloading_{{.*}}_implicit32_l{{[0-9]+}}(
// IMPLICIT: call void @__kmpc_distribute_for_static_loop_4u({{.*}}){{.*}}, !omp.loop ![[HINTS:[0-9]+]]
void implicit32(float *a, int n) {
#pragma omp target teams distribute parallel for
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// IMPLICIT-LABEL: define {{.*}} @__omp_offloading_{{.*}}_implicit64_l{{[0-9]+}}(
// IMPLICIT: call void @__kmpc_distribute_for_static_loop_8u({{.*}}){{.*}}, !omp.loop ![[HINTS]]
void implicit64(float *a, long long n) {
#pragma omp target teams distribute parallel for
  for (long long i = 0; i < n; ++i)
    a[i] += 1;
}

// IMPLICIT: ![[HINTS]] = !{![[SCHEDULE:[0-9]+]], ![[DIST_SCHEDULE:[0-9]+]]}
// IMPLICIT: ![[SCHEDULE]] = !{!"omp.loop.schedule.redistributable"}
// IMPLICIT: ![[DIST_SCHEDULE]] = !{!"omp.loop.dist_schedule.redistributable"}

#else

// Separate enclosing target/teams directives are not the combined directive,
// even when all of the pragmas have no explicit clauses.
// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_nested_l{{[0-9]+}}(
// NON_SIMPLE: call void @__kmpc_distribute_for_static_loop_4u(
void nested(float *a, int n) {
#pragma omp target
  {
#pragma omp teams
    {
#pragma omp distribute parallel for
      for (int i = 0; i < n; ++i)
        a[i] += 1;
    }
  }
}

// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_teams_combined_l{{[0-9]+}}(
// NON_SIMPLE: call void @__kmpc_distribute_for_static_loop_4u(
void teams_combined(float *a, int n) {
#pragma omp target
  {
#pragma omp teams distribute parallel for
    for (int i = 0; i < n; ++i)
      a[i] += 1;
  }
}

// These explicit schedules still use the callback runtime with zero chunk
// operands. Zero chunks alone must not cause redistributable metadata.
// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_explicit_chunk_l{{[0-9]+}}(
// NON_SIMPLE: call void @__kmpc_distribute_for_static_loop_4u(
void explicit_chunk(float *a, int n) {
#pragma omp target teams distribute parallel for schedule(static, 1)
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_explicit_auto_l{{[0-9]+}}(
// NON_SIMPLE: call void @__kmpc_distribute_for_static_loop_4u(
void explicit_auto(float *a, int n) {
#pragma omp target teams distribute parallel for schedule(auto)
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// Explicit static schedules without chunks are not implicit either.
// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_explicit_static_l{{[0-9]+}}(
void explicit_static(float *a, int n) {
#pragma omp target teams distribute parallel for schedule(static)
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_explicit_dist_l{{[0-9]+}}(
void explicit_dist(float *a, int n) {
#pragma omp target teams distribute parallel for dist_schedule(static)
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_explicit_both_l{{[0-9]+}}(
void explicit_both(float *a, int n) {
#pragma omp target teams distribute parallel for schedule(static, 1) dist_schedule(static, 32)
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// An implicit schedule is insufficient when any other explicit clause is used.
// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_with_order_l{{[0-9]+}}(
// NON_SIMPLE: call void @__kmpc_distribute_for_static_loop_4u(
void with_order(float *a, int n) {
#pragma omp target teams distribute parallel for order(concurrent)
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_with_private_l{{[0-9]+}}(
// NON_SIMPLE: call void @__kmpc_distribute_for_static_loop_4u(
void with_private(float *a, int n) {
  float tmp;
#pragma omp target teams distribute parallel for private(tmp)
  for (int i = 0; i < n; ++i) {
    tmp = a[i] + 1;
    a[i] = tmp;
  }
}

// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_with_lastprivate_l{{[0-9]+}}(
// NON_SIMPLE: call void @__kmpc_distribute_for_static_loop_4u(
void with_lastprivate(float *a, int n) {
  float last;
#pragma omp target teams distribute parallel for lastprivate(last)
  for (int i = 0; i < n; ++i) {
    last = a[i] + 1;
    a[i] = last;
  }
}

// Explicit capture clauses are excluded even though implicit ones are allowed.
// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_with_firstprivate_l{{[0-9]+}}(
// NON_SIMPLE: call void @__kmpc_distribute_for_static_loop_4u(
void with_firstprivate(float *a, int n) {
#pragma omp target teams distribute parallel for firstprivate(n)
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_with_map_l{{[0-9]+}}(
// NON_SIMPLE: call void @__kmpc_distribute_for_static_loop_4u(
void with_map(float *a, int n) {
#pragma omp target teams distribute parallel for map(tofrom: a[0:n])
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// SIMD and generic loop directives are outside the plain directive subset.
// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_with_simd_l{{[0-9]+}}(
// NON_SIMPLE: call void @__kmpc_distribute_for_static_loop_4u(
void with_simd(float *a, int n) {
#pragma omp target teams distribute parallel for simd
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// NON_SIMPLE-LABEL: define {{.*}} @__omp_offloading_{{.*}}_generic_loop_l{{[0-9]+}}(
// NON_SIMPLE: call void @__kmpc_distribute_for_static_loop_4u(
void generic_loop(float *a, int n) {
#pragma omp target teams loop
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

#endif
}

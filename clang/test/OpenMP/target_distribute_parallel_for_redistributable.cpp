// REQUIRES: amdgpu-registered-target
// RUN: %clang_cc1 -verify -fopenmp -triple x86_64-unknown-linux-gnu -fopenmp-targets=amdgcn-amd-amdhsa -emit-llvm-bc %s -o %t-host.bc
// RUN: %clang_cc1 -verify -fopenmp -triple amdgcn-amd-amdhsa -fopenmp-is-target-device -fopenmp-host-ir-file-path %t-host.bc -emit-llvm %s -o - | FileCheck %s --check-prefix=IMPLICIT
// RUN: %clang_cc1 -verify -fopenmp -triple amdgcn-amd-amdhsa -fopenmp-is-target-device -fopenmp-host-ir-file-path %t-host.bc -fopenmp-assume-teams-oversubscription -fopenmp-assume-threads-oversubscription -emit-llvm %s -o - | FileCheck %s --check-prefix=IMPLICIT
// RUN: %clang_cc1 -verify -fopenmp -triple x86_64-unknown-linux-gnu -fopenmp-targets=amdgcn-amd-amdhsa -DEXPLICIT_SCHEDULES -emit-llvm-bc %s -o %t-explicit-host.bc
// RUN: %clang_cc1 -verify -fopenmp -triple amdgcn-amd-amdhsa -fopenmp-is-target-device -fopenmp-host-ir-file-path %t-explicit-host.bc -DEXPLICIT_SCHEDULES -emit-llvm %s -o - | FileCheck %s --check-prefix=EXPLICIT --implicit-check-not='!omp.loop'
// RUN: %clang_cc1 -verify -fopenmp -triple amdgcn-amd-amdhsa -fopenmp-is-target-device -fopenmp-host-ir-file-path %t-explicit-host.bc -DEXPLICIT_SCHEDULES -fopenmp-assume-teams-oversubscription -fopenmp-assume-threads-oversubscription -emit-llvm %s -o - | FileCheck %s --check-prefix=EXPLICIT --implicit-check-not='!omp.loop'

// expected-no-diagnostics

extern "C" {
#ifndef EXPLICIT_SCHEDULES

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

// The schedule clauses are checked on the distribute parallel for directive
// even when target and teams are separate enclosing directives.
// IMPLICIT-LABEL: define {{.*}} @__omp_offloading_{{.*}}_nested_l{{[0-9]+}}(
// IMPLICIT: call void @__kmpc_distribute_for_static_loop_4u({{.*}}){{.*}}, !omp.loop ![[HINTS]]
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

// IMPLICIT: ![[HINTS]] = !{![[SCHEDULE:[0-9]+]], ![[DIST_SCHEDULE:[0-9]+]]}
// IMPLICIT: ![[SCHEDULE]] = !{!"omp.loop.schedule.redistributable"}
// IMPLICIT: ![[DIST_SCHEDULE]] = !{!"omp.loop.dist_schedule.redistributable"}

#else

// These explicit schedules still use the callback runtime with zero chunk
// operands. Zero chunks alone must not cause redistributable metadata.
// EXPLICIT-LABEL: define {{.*}} @__omp_offloading_{{.*}}_explicit_chunk_l{{[0-9]+}}(
// EXPLICIT: call void @__kmpc_distribute_for_static_loop_4u(
void explicit_chunk(float *a, int n) {
#pragma omp target teams distribute parallel for schedule(static, 1)
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// EXPLICIT-LABEL: define {{.*}} @__omp_offloading_{{.*}}_explicit_auto_l{{[0-9]+}}(
// EXPLICIT: call void @__kmpc_distribute_for_static_loop_4u(
void explicit_auto(float *a, int n) {
#pragma omp target teams distribute parallel for schedule(auto)
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// Explicit static schedules without chunks are not implicit either.
// EXPLICIT-LABEL: define {{.*}} @__omp_offloading_{{.*}}_explicit_static_l{{[0-9]+}}(
void explicit_static(float *a, int n) {
#pragma omp target teams distribute parallel for schedule(static)
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// EXPLICIT-LABEL: define {{.*}} @__omp_offloading_{{.*}}_explicit_dist_l{{[0-9]+}}(
void explicit_dist(float *a, int n) {
#pragma omp target teams distribute parallel for dist_schedule(static)
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

// EXPLICIT-LABEL: define {{.*}} @__omp_offloading_{{.*}}_explicit_both_l{{[0-9]+}}(
void explicit_both(float *a, int n) {
#pragma omp target teams distribute parallel for schedule(static, 1) dist_schedule(static, 32)
  for (int i = 0; i < n; ++i)
    a[i] += 1;
}

#endif
}

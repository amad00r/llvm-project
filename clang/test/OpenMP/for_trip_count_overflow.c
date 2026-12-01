// RUN: %clang_cc1 -triple x86_64-unknown-linux-gnu -fopenmp -O0 -emit-llvm -o - %s | FileCheck %s

// The last increment reaches UINT64_MAX without overflowing the loop counter.
// Adding the step while calculating the trip count must not wrap it to zero.
void overflowing_numerator(void) {
#pragma omp parallel for
  for (unsigned long long i = 0; i < ~0ULL; i += 0x1111111111111111ULL)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @overflowing_numerator.omp_outlined(
// CHECK: store i64 14, ptr %.omp.ub

// The same calculation must yield zero iterations when upper is zero.
void possibly_empty(unsigned long long upper, unsigned long long *out) {
#pragma omp parallel for
  for (unsigned long long i = 0; i < upper; i += 0x1111111111111111ULL)
    *out = i;
}

// CHECK-LABEL: define internal void @possibly_empty.omp_outlined(
// CHECK: icmp eq i64 {{.*}}, 0
// CHECK: phi i64 [ 0, %cond.true ], [ {{.*}}, %cond.false ]

// Runtime steps use the same safe rounding formula as constant steps.
void runtime_step(int upper, int step) {
#pragma omp parallel for
  for (int i = 0; i < upper; i += step)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @runtime_step.omp_outlined(
// CHECK: icmp eq i32 {{.*}}, 0
// CHECK: [[RS_NUM:%.*]] = sub nsw i32 {{.*}}, 1
// CHECK: [[RS_DIV:%.*]] = sdiv i32 [[RS_NUM]], {{%.*}}
// CHECK-NEXT: [[RS_COUNT:%.*]] = add nsw i32 [[RS_DIV]], 1
// CHECK: phi i32 [ 0, %cond.true ], [ [[RS_COUNT]], %cond.false ]

// Use unsigned subtraction for runtime bounds to cover the signed range.
void runtime_lower(int lower, int upper) {
#pragma omp parallel for
  for (int i = lower; i < upper; i += 3)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @runtime_lower.omp_outlined(
// CHECK: icmp eq i32 {{.*}}, 0
// CHECK: [[RL_NUM:%.*]] = sub i32 {{.*}}, 1
// CHECK-NEXT: [[RL_DIV:%.*]] = udiv i32 [[RL_NUM]], 3
// CHECK-NEXT: [[RL_COUNT:%.*]] = add i32 [[RL_DIV]], 1
// CHECK: phi i32 [ 0, %cond.true ], [ [[RL_COUNT]], %cond.false ]

// A zero lower bound uses the direct difference, then rounds after division.
void negative_adjusted_lower(int upper) {
#pragma omp parallel for
  for (int i = 0; i < upper; i += 3)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @negative_adjusted_lower.omp_outlined(
// CHECK: icmp eq i32 {{.*}}, 0
// CHECK: [[NEG_NUM:%.*]] = sub i32 {{.*}}, 1
// CHECK-NEXT: [[NEG_DIV:%.*]] = udiv i32 [[NEG_NUM]], 3
// CHECK-NEXT: [[NEG_COUNT:%.*]] = add i32 [[NEG_DIV]], 1
// CHECK: phi i32 [ 0, %cond.true ], [ [[NEG_COUNT]], %cond.false ]

// A positive lower bound also uses the direct difference and safe rounding.
void nonnegative_adjusted_lower(int upper) {
#pragma omp parallel for
  for (int i = 4; i < upper; i += 3)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @nonnegative_adjusted_lower.omp_outlined(
// CHECK: [[POS_DIFF:%.*]] = sub nsw i32 {{.*}}, 4
// CHECK: icmp eq i32 {{.*}}, 0
// CHECK: [[POS_NUM:%.*]] = sub nsw i32 {{.*}}, 1
// CHECK-NEXT: [[POS_DIV:%.*]] = sdiv i32 [[POS_NUM]], 3
// CHECK-NEXT: [[POS_COUNT:%.*]] = add nsw i32 [[POS_DIV]], 1
// CHECK: phi i32 [ 0, %cond.true ], [ [[POS_COUNT]], %cond.false ]

// Constant bounds fold the safe rounding formula to 4 iterations.
void constant_upper(void) {
#pragma omp parallel for
  for (int i = 0; i < 10; i += 3)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @constant_upper.omp_outlined(
// CHECK-NOT: %.diff
// CHECK: store i32 3, ptr %.omp.ub

// Check a partial final step and a step larger than the interval.
void partial_final_step(void) {
#pragma omp parallel for
  for (unsigned i = 0; i < 10; i += 3)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @partial_final_step.omp_outlined(
// CHECK: store i32 3, ptr %.omp.ub

void step_exceeds_interval(void) {
#pragma omp parallel for
  for (unsigned i = 0; i < 2; i += 3)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @step_exceeds_interval.omp_outlined(
// CHECK: store i32 0, ptr %.omp.ub

// Unit steps use the safe formula too, including the strict empty-loop guard.
void unit_step(int lower, int upper) {
#pragma omp parallel for
  for (int i = lower; i < upper; ++i)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @unit_step.omp_outlined(
// CHECK: [[UNIT_DIFF:%.*]] = sub i32 {{.*}}, {{.*}}
// CHECK: icmp eq i32 {{.*}}, 0
// CHECK: [[UNIT_SUB:%.*]] = sub i32 {{.*}}, 1
// CHECK-NEXT: [[UNIT_DIV:%.*]] = udiv i32 [[UNIT_SUB]], 1
// CHECK-NEXT: [[UNIT_COUNT:%.*]] = add i32 [[UNIT_DIV]], 1
// CHECK: phi i32 [ 0, %cond.true ], [ [[UNIT_COUNT]], %cond.false ]

// Inclusive bounds use (Upper - Lower) / Step + 1, without subtracting one
// before division or treating equal bounds as an empty loop.
void inclusive_bound(int upper) {
#pragma omp parallel for
  for (int i = 0; i <= upper; i += 3)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @inclusive_bound.omp_outlined(
// CHECK-NOT: %.diff
// CHECK: [[INC_DIFF:%.*]] = sub i32 {{.*}}, 0
// CHECK-NEXT: [[INC_DIV:%.*]] = udiv i32 [[INC_DIFF]], 3
// CHECK-NEXT: [[INC_COUNT:%.*]] = add i32 [[INC_DIV]], 1
// CHECK-NEXT: {{%.*}} = sub i32 [[INC_COUNT]], 1

void inclusive_single_iteration(void) {
#pragma omp parallel for
  for (unsigned i = 0; i <= 0; i += 3)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @inclusive_single_iteration.omp_outlined(
// CHECK: store i32 0, ptr %.omp.ub

// Decreasing loops normalize the bounds before computing their trip count.
// The last decrement reaches zero without overflowing the counter.
void decreasing_overflow(void) {
#pragma omp parallel for
  for (unsigned long long i = ~0ULL; i > 0; i -= 0x1111111111111111ULL)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @decreasing_overflow.omp_outlined(
// CHECK: store i64 14, ptr %.omp.ub

// The difference spans the full unsigned 32-bit range. There are 3 iterations,
// and the last increment reaches INT_MAX without overflowing the signed IV.
void signed_overflow(void) {
#pragma omp parallel for
  for (int i = (-2147483647 - 1); i < 2147483647; i += 1431655765)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @signed_overflow.omp_outlined(
// CHECK: store i32 2, ptr %.omp.ub

// Equal strict bounds at UINT_MAX must not schedule any iterations.
void empty_at_max(void) {
#pragma omp parallel for
  for (unsigned i = ~0U; i < ~0U; i += 3)
    __builtin_trap();
}

// CHECK-LABEL: define internal void @empty_at_max.omp_outlined(
// CHECK-NOT: call
// CHECK: ret void

// The outer loop's maximum reachable value is used to bound the inner loop.
// This calls calculateNumIters with RoundToStep=false:
// Lower + (Upper - Lower - 1) / 3 * 3.
// Adding one after the division would move that maximum past the last IV.
void nonrectangular_bounds(int lower, int upper) {
#pragma omp parallel for collapse(2)
  for (int i = lower; i < upper; i += 3)
    for (int j = i; j < upper; ++j)
      __builtin_trap();
}

// CHECK-LABEL: define internal void @nonrectangular_bounds.omp_outlined(
// CHECK: [[MAX_NUM:%.*]] = sub i32 {{.*}}, 1
// CHECK-NEXT: [[MAX_DIV:%.*]] = udiv i32 [[MAX_NUM]], 3
// CHECK-NEXT: [[MAX_OFFSET:%.*]] = mul i32 [[MAX_DIV]], 3
// CHECK-NEXT: [[MAX_IV:%.*]] = add i32 {{.*}}, [[MAX_OFFSET]]
// CHECK-NEXT: store i32 [[MAX_IV]], ptr %tmp

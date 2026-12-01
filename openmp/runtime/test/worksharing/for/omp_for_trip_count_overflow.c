// RUN: %libomp-compile-and-run
// RUN: %libomp-compile -O2 && %libomp-run

#include <limits.h>
#include <omp.h>
#include <stdio.h>
#include <stdlib.h>

// Use one thread so the iteration counter needs no reduction or atomics.
#define STEP 0x1111111111111111ULL

static int check(const char *name, int count, int expected) {
  if (count == expected)
    return 0;
  printf("%s: got %d iterations, expected %d\n", name, count, expected);
  return 1;
}

static int runtime_bounds(unsigned long long lower, unsigned long long upper,
                          unsigned long long step, int expected) {
  int count = 0;
#pragma omp parallel for num_threads(1) schedule(runtime)
  for (unsigned long long i = lower; i < upper; i += step)
    ++count;
  return check("runtime bounds and step", count, expected);
}

static int test(void) {
  int errors = 0;
  int count = 0;

  // Exactly 15 iterations. The last increment reaches ULLONG_MAX without
  // overflowing the IV, but adding STEP to the trip-count numerator overflows.
#pragma omp parallel for num_threads(1) schedule(runtime)
  for (unsigned long long i = 0; i < ULLONG_MAX; i += STEP)
    ++count;
  errors += check("constant bounds and step", count, 15);

  count = 0;
#pragma omp parallel for num_threads(1) schedule(runtime)
  for (unsigned long long i = ULLONG_MAX; i > 0; i -= STEP)
    ++count;
  errors += check("decreasing loop", count, 15);

  count = 0;
#pragma omp parallel for num_threads(1) schedule(runtime)
  for (unsigned long long i = 0; i <= ULLONG_MAX - 1; i += STEP)
    ++count;
  errors += check("inclusive upper bound", count, 15);

  count = 0;
#pragma omp parallel for num_threads(1) schedule(runtime)
  for (int i = INT_MIN; i < INT_MAX; i += 1431655765)
    ++count;
  errors += check("signed range", count, 3);

  // Keep these inputs nonconstant even in the optimized run.
  volatile unsigned long long lower = ULLONG_MAX, upper = ULLONG_MAX,
                              step = STEP;
  errors += runtime_bounds(0, upper, step, 15);
  errors += runtime_bounds(0, 0, step, 0);
  errors += runtime_bounds(lower, upper, step, 0);
  errors += runtime_bounds(9, 3, step, 0);
  errors += runtime_bounds(0, 10, 3, 4);
  errors += runtime_bounds(0, 2, 3, 1);
  return errors;
}

int main(void) {
  int errors = 0;
  omp_sched_t schedules[] = {omp_sched_static, omp_sched_dynamic,
                             omp_sched_guided};
  for (unsigned s = 0; s < sizeof(schedules) / sizeof(schedules[0]); ++s) {
    omp_set_schedule(schedules[s], 1);
    errors += test();
  }
  return errors ? EXIT_FAILURE : EXIT_SUCCESS;
}

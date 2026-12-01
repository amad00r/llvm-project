// RUN: %libomptarget-compile-run-and-check-generic
// RUN: %libomptarget-compileopt-run-and-check-generic

#include <limits.h>
#include <stdio.h>
#include <stdlib.h>

// Use one team and one thread so the mapped counter has only one writer.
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
#pragma omp target teams distribute parallel for map(tofrom : count)           \
    num_teams(1) thread_limit(1) num_threads(1)
  for (unsigned long long i = lower; i < upper; i += step)
    ++count;
  return check("runtime bounds and step", count, expected);
}

int main(void) {
  int errors = 0;
  int count = 0;

  // This must execute 15 iterations, not skip the loop after the trip-count
  // numerator wraps. The last increment reaches ULLONG_MAX without wrapping.
#pragma omp target teams distribute parallel for map(tofrom : count)           \
    num_teams(1) thread_limit(1) num_threads(1)
  for (unsigned long long i = 0; i < ULLONG_MAX; i += STEP)
    ++count;
  errors += check("constant bounds and step", count, 15);

  count = 0;
#pragma omp target teams distribute parallel for map(tofrom : count)           \
    num_teams(1) thread_limit(1) num_threads(1)
  for (unsigned long long i = ULLONG_MAX; i > 0; i -= STEP)
    ++count;
  errors += check("decreasing loop", count, 15);

  count = 0;
#pragma omp target teams distribute parallel for map(tofrom : count)           \
    num_teams(1) thread_limit(1) num_threads(1)
  for (unsigned long long i = 0; i <= ULLONG_MAX - 1; i += STEP)
    ++count;
  errors += check("inclusive upper bound", count, 15);

  volatile unsigned long long lower = ULLONG_MAX, upper = ULLONG_MAX,
                              step = STEP;
  errors += runtime_bounds(0, upper, step, 15);
  errors += runtime_bounds(0, 0, step, 0);
  errors += runtime_bounds(lower, upper, step, 0);
  errors += runtime_bounds(9, 3, step, 0);
  errors += runtime_bounds(0, 10, 3, 4);
  errors += runtime_bounds(0, 2, 3, 1);

  if (errors)
    return EXIT_FAILURE;
  printf("PASS\n");
  return EXIT_SUCCESS;
}

// CHECK: PASS

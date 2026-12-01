#include <stdint.h>
#include <stdio.h>

// A valid serial loop visits each value from 0 through UINT64_MAX - 2 once.
// With schedule(static, 1), the inner parallel loop advances by its thread
// count. Near the end, that addition can wrap a uint64_t index back to a
// value that the same thread already visited.
int main(void) {
  int hits[256] = {0};

#pragma omp target teams distribute parallel for num_teams(1) thread_limit(256) schedule(static, 1) map(tofrom: hits)
  for (uint64_t i = 0; i < UINT64_MAX - 1; ++i) {
    if (i < 256) {
      int old;
#pragma omp atomic capture
      { old = hits[i]; hits[i]++; }
      if (old != 0)
        __builtin_trap(); // Revisited an iteration after index wraparound.
    }
  }

  printf("completed: hits[0]=%d hits[1]=%d\n", hits[0], hits[1]);
  return 0;
}

// int main(void) {
//     #pragma omp target teams distribute parallel for
//     for (unsigned long long i = 0; i < ~0ULL; i += 0x1111111111111111ULL)
//         __builtin_trap();
//     return 0;
// }



// void foo(void) {
//     int stride = 0;
//     #pragma omp for
//     for (unsigned long long i = 0; i < ~0ULL; i += stride)
//         {}
// }

#include <limits.h>
int main(void) {
    int step = INT_MIN;
    #pragma omp for
    for (int i = 0; i > 0; i += step)
        main();
    return 0;
}

// int a(void) { return INT_MIN; }
// void foo(void) {
//     #pragma omp target
//     {}
// }


// void foo(void) {
//     #pragma omp for
//     ;
// }
// for (;;) {}

// for (unsigned long long i = 0; i < ~0ULL; i += 0x1111111111111111ULL)
//     __builtin_trap();
// void foo(void) {
//     #pragma omp for
//     for (int i = 0; i < 2; ++i)
//         __builtin_trap();
// }

int main(void) {
    #pragma omp target teams distribute parallel for schedule(static, 1) thread_limit(256)
    for (unsigned long long i = 0; i < ~0ULL; i += 0x1111111111111111ULL)
        __builtin_trap();
    return 0;
}



// int main(void) {
//     unsigned long long ub = 0xFFFFFFFFFFFFFFFFULL;
//     unsigned long long step = 0x1111111111111111ULL;
//     #pragma omp target teams distribute parallel for schedule(static, 1) thread_limit(256)
//     for (unsigned long long i = 0; i < ub; i += step)
//         __builtin_trap();
//     return 0;
// }

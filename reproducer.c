

// void foo(float *V, unsigned N) {
//     #pragma omp target teams distribute parallel for
//     for (unsigned i = 0; i < N; i += 2) {
//         ++V[i + 0];
//         ++V[i + 1];
//     }
// }
void foo(float *V, int N) {
    #pragma omp target teams distribute parallel for
    for (int i = 0; i < N; ++i)
        ++V[i];
}

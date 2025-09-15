#include <iostream>
#include <cstdlib>
#include <chrono>

int main() {
    const int N = 1 << 24; // ~16 million elements
    double *a = new double[N];

    // Initialize array
    for (int i = 0; i < N; ++i) a[i] = 1.0;

    auto start = std::chrono::high_resolution_clock::now();

    // Offload to GPU using OpenACC
    #pragma acc data copy(a[0:N])
    {
        #pragma acc parallel loop
        for (int i = 0; i < N; ++i) {
            a[i] = 2.0 * a[i];
        }
    }

    auto end = std::chrono::high_resolution_clock::now();
    double elapsed = std::chrono::duration<double>(end - start).count();
    std::cout << "Time (sec): " << elapsed << std::endl;

    // Print first 10 results to verify
    for (int i = 0; i < 10; ++i)
        std::cout << "a[" << i << "] = " << a[i] << std::endl;

    delete[] a;
    return 0;
}


#include <iostream>
#include <vector>
#include <cstdlib>
#include <cuda_runtime.h>
using namespace std;

__global__ void mergeSortStep(int *input, int *output,
                              int n, int width) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    int start = tid * (2 * width);

    if(start >= n) return;

    int mid = min(start + width, n);
    int end = min(start + 2 * width, n);

    int i = start;
    int j = mid;
    int k = start;

    while(i < mid && j < end) {
        if(input[i] <= input[j])
            output[k++] = input[i++];
        else
            output[k++] = input[j++];
    }

    while(i < mid)
        output[k++] = input[i++];

    while(j < end)
        output[k++] = input[j++];
}

int main(int argc, char* argv[]) {
    int n = 100000;

    if(argc > 1)
        n = atoi(argv[1]);

    if(n <= 0) {
        cerr << "Invalid input size\n";
        return 1;
    }

    vector<int> data(n);
    vector<int> result(n);

    srand(42);
    for(int i = 0; i < n; i++)
        data[i] = rand() % 100000;

    int *d_input, *d_output;

 cudaMalloc((void**)&d_input, n * sizeof(int));
cudaMalloc((void**)&d_output, n * sizeof(int));

    cudaMemcpy(d_input, data.data(),
               n * sizeof(int), cudaMemcpyHostToDevice);

    for(int width = 1; width < n; width *= 2) {
        int segments = (n + 2 * width - 1) / (2 * width);
        int threads = 256;
        int blocks = (segments + threads - 1) / threads;

        mergeSortStep<<<blocks, threads>>>(
            d_input, d_output, n, width);

        cudaDeviceSynchronize();

        int *temp = d_input;
        d_input = d_output;
        d_output = temp;
    }

    cudaMemcpy(result.data(), d_input,
               n * sizeof(int), cudaMemcpyDeviceToHost);

    bool sorted = true;

    for(int i = 1; i < n; i++) {
        if(result[i] < result[i-1]) {
            sorted = false;
            break;
        }
    }

    cout << "CUDA PARALLEL MERGE SORT\n";
    cout << "Input size: " << n << endl;
    cout << "First 10 sorted elements: ";

    for(int i = 0; i < min(n, 10); i++)
        cout << result[i] << " ";

    cout << "\nValidation: "
         << (sorted ? "PASSED" : "FAILED") << endl;

    cudaFree(d_input);
    cudaFree(d_output);

    return sorted ? 0 : 1;
}

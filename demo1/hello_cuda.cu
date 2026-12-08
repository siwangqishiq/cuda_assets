#include <stdio.h>
#include <cuda_runtime.h>

__global__ void hello_cuda(){
    printf("Hello CUDA from GPU!\n");
}

int main(){
    hello_cuda<<<8, 2>>>();
    cudaDeviceSynchronize();
    printf("Host device end.\n");
    return 0;
}



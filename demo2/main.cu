#include <stdio.h>
#include <cuda_runtime.h>

__global__ void printHello(){
    int blockId = blockIdx.x;
    int threadId = threadIdx.x;
    printf("Hello from GPU blockid = %d , threadid = %d \n"
                ,blockId , threadId);
}

int main(){
    dim3 gridSize(2);
    dim3 blockSize(4);

    printHello<<<gridSize, blockSize>>>();
    cudaDeviceSynchronize();

    printf("Host device end.\n");
    return 0;
}
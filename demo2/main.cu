#include <stdio.h>
#include <cuda_runtime.h>

__global__ void printHello(){
    int blockId = blockIdx.x;
    int threadId = threadIdx.x;
    printf("Hello from GPU blockid = %d , threadid = %d \n"
                ,blockId , threadId);
}

__global__ void printTid(){
    int blockId = blockIdx.x;
    int threadId = threadIdx.x;
    int tid = threadId + blockDim.x * blockId;
    printf("Hello from GPU tid = %d \n", tid);
}

int main(){
    dim3 gridSize(2);
    dim3 blockSize(4);

    printHello<<<gridSize, blockSize>>>();
    cudaDeviceSynchronize();
    printf("Host device step1 end.\n");

    printTid<<<gridSize, blockSize>>>();
    cudaDeviceSynchronize();
    printf("Host device step2 end.\n");
    return 0;
}

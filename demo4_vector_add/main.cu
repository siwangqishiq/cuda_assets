#include <stdio.h>
#include <stdexcept>

void setupGpu(){
    int deviceCount = 0;
    if(cudaGetDeviceCount(&deviceCount) != cudaSuccess){
        throw std::runtime_error("cudaGetDeviceCount error!");
    }

    if(deviceCount <= 0){
        throw std::runtime_error("Not found cuda device");
    }

    int deviceIndex = 0;
    cudaSetDevice(deviceIndex);
    cudaDeviceProp prop;
    cudaGetDeviceProperties(&prop, deviceIndex);

    printf("Device name : %s\n",prop.name);
}

__global__ void add(float *input_a, float *input_b,const int N,float *output){
    int tid = blockIdx.x * blockDim.x + threadIdx.x;

    // printf("block idx %d threadid %d\n", blockIdx.x, threadIdx.x);
    if(tid < N){
        output[tid] = input_a[tid] + input_b[tid];
    }
    // printf("block tid %d N = %d\n", tid , N);
}

int main(){
    setupGpu();

    constexpr unsigned int size = 1024;
    
    float input_a[size];
    float input_b[size];
    for(int i = 0 ;  i < size ; i++){
        input_a[i] = 1.0f;
        input_b[i] = 2.0f;
    }

    float *input_a_device;
    float *input_b_device;
    float *output_device;

    cudaEvent_t start;
    cudaEvent_t stop;

    cudaEventCreate(&start);
    cudaEventCreate(&stop);

    cudaEventRecord(start);

    size_t sizeInByte = size * sizeof(float);
    cudaMalloc(&input_a_device, sizeInByte);
    cudaMalloc(&input_b_device, sizeInByte);
    cudaMalloc(&output_device, sizeInByte);

    cudaMemcpy(input_a_device, input_a, sizeInByte, cudaMemcpyHostToDevice);
    cudaMemcpy(input_b_device, input_b, sizeInByte, cudaMemcpyHostToDevice);
    cudaMemset(output_device, 0, sizeInByte);

    dim3 gridSize(32,1,1);
    dim3 blockSize(size/32,1,1);
    add<<<gridSize,blockSize>>>(input_a_device, input_b_device, size, output_device);

    cudaEventRecord(stop);
    cudaEventSynchronize(stop);

    float elapsed = 0.0f;
    cudaEventElapsedTime(&elapsed, start, stop);
    printf("Kernel time: %f ms\n", elapsed);

    cudaDeviceSynchronize();

    float output[size];
    cudaMemcpy(output, output_device, sizeInByte, cudaMemcpyDeviceToHost);

    cudaEventDestroy(start);
    cudaEventDestroy(stop);

    cudaFree(input_a_device);
    cudaFree(input_b_device);
    cudaFree(output_device);

    for(int i = 0 ; i < 20; i++){
        printf("output[%d] = %f \n", i , output[i]);
    }

    return 0;
}

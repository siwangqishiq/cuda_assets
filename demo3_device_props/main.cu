#include <stdio.h>
#include <cuda_runtime.h>


int main(){
    int deviceCount = 0;
    cudaGetDeviceCount(&deviceCount);
    printf("deviceCount = %d\n",deviceCount);

    if(deviceCount <= 0){
        printf("Not found cuda device\n");
        return -1;
    }

    auto ret = cudaSetDevice(0);
    if(ret != cudaSuccess){
        printf("set cuda device error!\n");
        return -1;
    }

    cudaDeviceProp prop;
    cudaGetDeviceProperties(&prop, 0);    
    printf("device props name: %s\n",prop.name);
    printf("SM count : %d\n", prop.multiProcessorCount);
    printf("Device memory size : %zu MB\n",prop.totalGlobalMem / (1024 * 1024));
    
    return 0;
}

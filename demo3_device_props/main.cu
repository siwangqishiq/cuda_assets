#include <stdio.h>
#include <cuda_runtime.h>


int main(){
    int deviceCount = 0;
    cudaGetDeviceCount(&deviceCount);
    printf("deviceCount = %d\n",deviceCount);

    if(deviceCount <= 0){
        printf("Not found cuda device\n");
        return 0;
    }

    cudaDeviceProp prop;
    cudaGetDeviceProperties(&prop, 0);    
    printf("device props name: %s\n",prop.name);
    return 0;
}

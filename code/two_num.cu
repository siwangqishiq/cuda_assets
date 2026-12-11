#include <stdio.h>
#include <vector>
#include <iostream>

using namespace std;

__global__ void kernel_two_sum2(int *device_input_num,const int target, const int N, int *output){
    // printf("output value %d, %d \n",output[0], output[1]);
    for(int i = 0 ; i < N; i++){
        int a = device_input_num[i];
        for(int j = 0; j < N ;j++){
            if(i != j){
                if(a + device_input_num[j] == target){
                    output[0] = i;
                    output[1] = j;
                    return;
                }
            }
        }//end for j
    }//end for i
}

__global__ void kernel_two_sum(int *device_input_num,const int target, const int N, int *output){
    int tid = blockDim.x * blockIdx.x + threadIdx.x;
    int stride = blockDim.x;
    for(int i = tid ; i< N ; i+= stride){
        for(int j = 0; j < N ;j++){
            if(i != j){
                if(device_input_num[i] + device_input_num[j] == target){
                    output[0] = i;
                    output[1] = j;
                    return;
                }
            }
        }//end for j
    }//end for i
}

vector<int> twoSum(vector<int>& nums, int target) {
    const int numSize = nums.size();

    int *device_input_num;
    cudaMalloc(&device_input_num,  numSize * sizeof(int));
    cudaMemcpy(device_input_num, nums.data(), numSize * sizeof(int), cudaMemcpyHostToDevice);

    int output[2];
    output[0] = -1;
    output[1] = -2;
    int *device_output;
    cudaMalloc(&device_output,  2 * sizeof(int));
    cudaMemcpy(device_output, output, 2 * sizeof(int), cudaMemcpyHostToDevice);

    dim3 gridSize((numSize - 1) /32 + 1,1,1);
    dim3 blockSize(32,1,1);

    kernel_two_sum<<<gridSize,blockSize>>>(device_input_num , target , numSize, device_output);

    cudaDeviceSynchronize();
    cudaMemcpy(output, device_output, 2 * sizeof(int), cudaMemcpyDeviceToHost);

    return {output[0],output[1]};
}

int main(){
    vector<int> nums = {2,7,11,15};
    int target = 9;
    auto result = twoSum(nums, target);
    std::cout << "result " << result[0] << " , " << result[1] << std::endl;    
    return 0;
}




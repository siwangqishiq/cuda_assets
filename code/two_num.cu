#include <stdio.h>
#include <vector>
#include <iostream>

using namespace std;

__global__ void kernel_two_sum(int *device_input_num,const int target, const int N, int *output){
    printf("output value %d, %d \n",output[0], output[1]);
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

    kernel_two_sum<<<1,1>>>(device_input_num , target , 1, device_output);

    cudaDeviceSynchronize();

    return {output[0],output[1]};
}


int main(){
    vector<int>& nums = {2,7,11,15};
    int target = 9;
    auto result = twoSum(nums, target);
    std::cout << "result " << result[0] << " , " << result[1] << std::endl;    
    return 0;
}




#include "common.h"

#include <device_launch_parameters.h>

#include <cmath>
#include <iostream>
#include <random>

// TODO 10: Implement the matrix multiplication kernel
__global__ void matrixMultiplicationNaive(float* const matrixP, const float* const matrixM, const float* const matrixN,
                                          const unsigned sizeMX, const unsigned sizeNY, const unsigned sizeXY)
{
    // TODO 10a: Compute the P matrix global index for each thread along x and y dimentions.
    // Remember that each thread of the kernel computes the result of 1 unique element of P
    const unsigned px =
        blockIdx.x * blockDim.x + threadIdx.x;

    const unsigned py =
        blockIdx.y * blockDim.y + threadIdx.y;

    // TODO 10b: Check if px or py are out of bounds. If they are, return.
    if (px >= sizeMX || py >= sizeNY)
    {
        return;
    }
    // TODO 10c: Compute the dot product for the P element in each thread
    // This loop will be the same as the host loop
    float dot = 0.0f;

    for (unsigned k = 0; k < sizeXY; ++k)
    {
        dot += matrixM[k * sizeMX + px]
             * matrixN[py * sizeXY + k];
    }

    // TODO 10d: Copy dot to P matrix
    matrixP[py * sizeMX + px] = dot;
}

int main(int argc, char *argv[])
{
    // TODO 1: Initialize sizes. Start with simple like 16x16, then try 32x32.
    // Then try large multiple-block square matrix like 64x64 up to 2048x2048.
    // Then try square, non-power-of-two like 15x15, 33x33, 67x67, 123x123, and 771x771
    // Then try rectangles with powers of two and then non-power-of-two.
    const unsigned sizeMX = 31;
    const unsigned sizeXY = 15;
    const unsigned sizeNY = 17;

    // TODO 2: Allocate host 1D arrays for:
    const size_t countM =
        static_cast<size_t>(sizeMX) * sizeXY;

    const size_t countN =
        static_cast<size_t>(sizeXY) * sizeNY;

    const size_t countP =
        static_cast<size_t>(sizeMX) * sizeNY;

    float* matrixM = new float[countM];
    float* matrixN = new float[countN];
    float* matrixP = new float[countP];
    float* matrixPGold = new float[countP];

    // LOOK: Setup random number generator and fill host arrays and the scalar a.
    std::random_device rd;
    std::mt19937 mt(rd());
    std::uniform_real_distribution<float> dist(0.0, 1.0);

    // Fill matrix M on host
    for (unsigned i = 0; i < sizeMX * sizeXY; i++)
        matrixM[i] = dist(mt);

    // Fill matrix N on host
    for (unsigned i = 0; i < sizeXY * sizeNY; i++)
        matrixN[i] = dist(mt);

    // TODO 3: Compute "gold" reference standard
    for (unsigned py = 0; py < sizeNY; ++py)
    {
        for (unsigned px = 0; px < sizeMX; ++px)
        {
            float dot = 0.0f;

            for (unsigned k = 0; k < sizeXY; ++k)
            {
                dot += matrixM[k * sizeMX + px]
                    * matrixN[py * sizeXY + k];
            }

            matrixPGold[py * sizeMX + px] = dot;
        }
    }

    // Device arrays
    float* d_matrixM = nullptr;
    float* d_matrixN = nullptr;
    float* d_matrixP = nullptr;

    // TODO 4: Allocate memory on the device for d_matrixM, d_matrixN, d_matrixP.
    const size_t bytesM = countM * sizeof(float);
    const size_t bytesN = countN * sizeof(float);
    const size_t bytesP = countP * sizeof(float);

    CUDA(cudaMalloc((void**)&d_matrixM, bytesM));
    CUDA(cudaMalloc((void**)&d_matrixN, bytesN));
    CUDA(cudaMalloc((void**)&d_matrixP, bytesP));

    // TODO 5: Copy array contents of M and N from the host (CPU) to the device (GPU)
    CUDA(cudaMemcpy(
        d_matrixM,
        matrixM,
        bytesM,
        cudaMemcpyHostToDevice
    ));

    CUDA(cudaMemcpy(
        d_matrixN,
        matrixN,
        bytesN,
        cudaMemcpyHostToDevice
    ));

    CUDA(cudaDeviceSynchronize());

    ////////////////////////////////////////////////////////////
    std::cout << "****************************************************" << std::endl;
    std::cout << "***Matrix Multiplication***" << std::endl;

    // LOOK: Use the clearHostAndDeviceArray function to clear matrixP and d_matrixP
    clearHostAndDeviceArray(matrixP, d_matrixP, sizeMX * sizeNY);

    // TODO 6: Assign a 2D distribution of BS_X x BS_Y x 1 CUDA threads within
    // Calculate number of blocks along X and Y in a 2D CUDA "grid" using divup
    // HINT: The shape of matrices has no impact on launch configuaration
    DIMS dims;

    dims.dimBlock = dim3(16, 16, 1);

    dims.dimGrid = dim3(
        divup(sizeMX, dims.dimBlock.x),
        divup(sizeNY, dims.dimBlock.y),
        1
    );

    // TODO 7: Launch the matrix transpose kernel
    matrixMultiplicationNaive<<<dims.dimGrid, dims.dimBlock>>>(
        d_matrixP,
        d_matrixM,
        d_matrixN,
        sizeMX,
        sizeNY,
        sizeXY
    );

    CUDA(cudaGetLastError());
    CUDA(cudaDeviceSynchronize());

    // TODO 8: copy the answer back to the host (CPU) from the device (GPU)
    CUDA(cudaMemcpy(
        matrixP,
        d_matrixP,
        bytesP,
        cudaMemcpyDeviceToHost
    ));

    // LOOK: Use compareReferenceAndResult to check the result
    compareReferenceAndResult(matrixPGold, matrixP, sizeMX * sizeNY, 1e-3);

    std::cout << "****************************************************" << std::endl << std::endl;
    ////////////////////////////////////////////////////////////

    // TODO 9: free device memory using cudaFree
    CUDA(cudaFree(d_matrixM));
    CUDA(cudaFree(d_matrixN));
    CUDA(cudaFree(d_matrixP));

    // free host memory
    delete[] matrixM;
    delete[] matrixN;
    delete[] matrixP;
    delete[] matrixPGold;

    // successful program termination
    return 0;
}

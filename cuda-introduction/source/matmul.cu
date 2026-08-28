#include "common.h"

#include <device_launch_parameters.h>

#include <cmath>
#include <iostream>
#include <random>

// TODO 10: Implement the matrix multiplication kernel
__global__ void matrixMultiplicationNaive(float* const matrixP, const float* const matrixM, const float* const matrixN,
                                          const unsigned int rowsM, const unsigned int colsN, const unsigned int colsMrowsN)
{
    // TODO 10a: Compute the P matrix global index for each thread along x and y dimentions.
    // Remember that each thread of the kernel computes the result of 1 unique element of P
    unsigned int colPN = (blockIdx.x * blockDim.x) + threadIdx.x;
    unsigned int rowPM = (blockIdx.y * blockDim.y) + threadIdx.y;

    // TODO 10b: Check if px or py are out of bounds. If they are, return.
    if (colPN >= colsN || rowPM >= rowsM)
    {
        return;
    }

    // TODO 10c: Compute the dot product for the P element in each thread
    // This loop will be the same as the host loop
    float dot = 0.0;

    for (unsigned int k = 0; k < colsMrowsN; k++)
    {
        // Traverse the current row of M and the current column of N
        dot += matrixM[rowPM * colsMrowsN + k] * matrixN[k * colsN + colPN];
    }

    // TODO 10d: Copy dot to P matrix
    matrixP[rowPM * colsN + colPN] = dot;
}

int main(int argc, char *argv[])
{
    // TODO 1: Initialize sizes. Start with simple like 16x16, then try 32x32.
    // Then try large multiple-block square matrix like 64x64 up to 2048x2048.
    // Then try square, non-power-of-two like 15x15, 33x33, 67x67, 123x123, and 771x771
    // Then try rectangles with powers of two and then non-power-of-two.
    const unsigned int rowsM = 7771;
    const unsigned int colsMrowsN = 33;
    const unsigned int colsN = 2048;

    const unsigned int sizeM = rowsM * colsMrowsN;
    const unsigned int sizeN = colsMrowsN * colsN;
    const unsigned int sizeP = rowsM * colsN;

    const unsigned int sizeMBytes = sizeM * sizeof(float);
    const unsigned int sizeNBytes = sizeN * sizeof(float);
    const unsigned int sizePBytes = sizeP * sizeof(float);

    // TODO 2: Allocate host 1D arrays for:
    // matrixM[rowsM, colsMrowsN]
    // matrixN[colsMrowsN, colsN]
    // matrixP[rowsM, colsN]
    // matrixPGold[rowsM, colsN]
    float* matrixM = new float[sizeM];
    float* matrixN = new float[sizeN];
    float* matrixP = new float[sizeP];
    float* matrixPGold = new float[sizeP];

    // LOOK: Setup random number generator and fill host arrays and the scalar a.
    std::random_device rd;
    std::mt19937 mt(rd());
    std::uniform_real_distribution<float> dist(0.0, 1.0);

    // Fill matrix M on host
    for (unsigned int i = 0; i < sizeM; i++)
        matrixM[i] = dist(mt);

    // Fill matrix N on host
    for (unsigned int i = 0; i < sizeN; i++)
        matrixN[i] = dist(mt);

    // TODO 3: Compute "gold" reference standard
    for (unsigned int rowM = 0; rowM < rowsM; rowM++)
    {
        for (unsigned int colN = 0; colN < colsN; colN++)
        {
            float dot = 0.0f;

            for (unsigned int k = 0; k < colsMrowsN; k++)
            {
                // Traverse the current row of M and the current column of N
                dot += matrixM[rowM * colsMrowsN + k] * matrixN[k * colsN + colN];
            }

            // Row of M marks row of P, Column of N marks column of P
            matrixPGold[rowM * colsN + colN] = dot;
        }
    }

    // Device arrays
    float *d_matrixM, *d_matrixN, *d_matrixP;

    // TODO 4: Allocate memory on the device for d_matrixM, d_matrixN, d_matrixP.
    CUDA(cudaMalloc((void**)&d_matrixM, sizeMBytes));
    CUDA(cudaMalloc((void**)&d_matrixN, sizeNBytes));
    CUDA(cudaMalloc((void**)&d_matrixP, sizePBytes));

    // TODO 5: Copy array contents of M and N from the host (CPU) to the device (GPU)
    CUDA(cudaMemcpy(d_matrixM, matrixM, sizeMBytes, cudaMemcpyHostToDevice));
    CUDA(cudaMemcpy(d_matrixN, matrixN, sizeNBytes, cudaMemcpyHostToDevice));

    CUDA(cudaDeviceSynchronize());

    ////////////////////////////////////////////////////////////
    std::cout << "****************************************************" << std::endl;
    std::cout << "***Matrix Multiplication***" << std::endl;

    // LOOK: Use the clearHostAndDeviceArray function to clear matrixP and d_matrixP
    clearHostAndDeviceArray(matrixP, d_matrixP, sizeP);

    // TODO 6: Assign a 2D distribution of BS_X x BS_Y x 1 CUDA threads within
    // Calculate number of blocks along X and Y in a 2D CUDA "grid" using divup
    // HINT: The shape of matrices has no impact on launch configuaration
    const unsigned int BS_X = 16;
    const unsigned int BS_Y = 16;
    DIMS dims;
    dims.dimBlock = dim3(BS_X, BS_Y, 1);
    dims.dimGrid = dim3(divup(colsN, dims.dimBlock.x), divup(rowsM, dims.dimBlock.y), 1);

    // TODO 7: Launch the matrix transpose kernel
    matrixMultiplicationNaive<<<dims.dimGrid, dims.dimBlock>>>(d_matrixP, d_matrixM, d_matrixN, rowsM, colsN, colsMrowsN);

    // TODO 8: copy the answer back to the host (CPU) from the device (GPU)
    CUDA(cudaMemcpy(matrixP, d_matrixP, sizePBytes, cudaMemcpyDeviceToHost));

    // LOOK: Use compareReferenceAndResult to check the result
    compareReferenceAndResult(matrixPGold, matrixP, sizeP, 1e-3);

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

# Project 0: Getting Started

**University of Pennsylvania, CIS 5650: GPU Programming and Architecture**

- **Name:** Qingyao Tian
- **GitHub:** [LetTucee-T](https://github.com/LetTucee-T)
- **Repository:** [Project0-Getting-Started](https://github.com/LetTucee-T/Project0-Getting-Started)
- **Computer:** Personal laptop

## Development environment

| Component | Configuration |
| --- | --- |
| Operating system | Windows 11 |
| CPU | Intel Core i7-14650HX, 2.20 GHz |
| CUDA GPU | NVIDIA GeForce RTX 4070 Laptop GPU, 8 GB |
| Compute capability | **8.9 (`sm_89`)** |
| IDE | Visual Studio 2022, x64 |
| CUDA Toolkit | CUDA 12.9 |
| Nsight tools | Nsight Visual Studio Edition; Nsight Systems 2025.1.3; Nsight Compute 2025.2.0 |
| Browser used for the screenshots | Microsoft Edge 151.0.4129.107 |

## 1. Build and run CUDA GL Check

The application title shows my name, the GPU model, and **SM 8.9**. This demonstrates the CUDA/OpenGL interoperability path used by this program.

![CUDA GL Check window with name, GPU, and SM 8.9](images/cuda-gl-check.png)

## 2. Nsight CUDA debugging

I used Nsight Visual Studio Edition to pause `createVersionVisualization` at the bounds check in `cuda-gl-check/src/kernel.cu`.

### Initial breakpoint

![Initial CUDA breakpoint with Autos and Warp Info](images/Nsight%20Debugging%201.png)

### Next Active Warp

![Autos and Warp Info after Next Active Warp](images/Nsight%20Debugging%202%20%28Next%20Active%20Wrap%29.png)

### Conditional breakpoint

![Conditional breakpoint at index 1001 with Autos and Warp Info](images/Highlight_Wrap.png)

## 3. Nsight Systems

I captured a report for `cuda-gl-check.exe` with Nsight Systems.

![Nsight Systems timeline overview](images/Nsight%20Systems%201.png)

![Nsight Systems timeline with CUDA API and CPU thread activity](images/Nsight%20Systems%202.png)

![Nsight Systems Analysis Summary](images/Nsight%20Systems%20Analysis%20Summary.png)

## 4. Nsight Compute

I obtained a report for `createVersionVisualization` on the RTX 4070 Laptop GPU.

### Summary

![Nsight Compute Summary](images/Nsight%20Compute%20Summary.png)

### Details

![Nsight Compute throughput, launch statistics, and occupancy](images/Nsight%20Compute%20Details%201.png)

![Nsight Compute occupancy and workload distribution](images/Nsight%20Compute%20Details%202.png)

## 5. WebGL

![Browser Graphics Feature Status showing hardware-accelerated WebGL and WebGPU Image 1](images/WebGL.png)
![Browser Graphics Feature Status showing hardware-accelerated WebGL and WebGPU Image 2](images/WebGL_2.png)

## 6. WebGPU

![WebGPU report with NVIDIA adapter information and successful checks](images/WebGPU.png)

## 7. Additional CUDA Introduction exercises

I also completed the optional CUDA Introduction exercises: SAXPY, matrix copy/transpose, and matrix multiplication. Since they are not required by this project, I will not go into the details of these implementations.

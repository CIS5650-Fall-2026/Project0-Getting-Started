Project 0 Getting Started
====================

**University of Pennsylvania, CIS 5650: GPU Programming and Architecture, Project 0**

* Weike Qian
    - LinkdIn: https://www.linkedin.com/in/weikeqian/
    - personal website: https://rev3nus.homes/
* Tested on: Windows 11, Intel Core i9-13980HX @ 2.22GHz, NVIDIA GeForce RTX 4080 Laptop GPU (Compute Capability / SM 8.9), 12GB VRAM (Personal Laptop)

## Part 2.1: CUDA GL Check

**GPU Compute Capability (SM): 8.9**

Built and ran `cuda-gl-check` using CMake (Visual Studio 17 2022, x64) with CUDA Toolkit 13.3. 

![CUDA GL Check output](images/pic0.png)

### Nsight Debugging

Set a breakpoint at `kernel.cu` line 79 and used Nsight Visual Studio Edition (Next-Gen CUDA Debugging) to inspect thread state. Set a conditional breakpoint on `index == 2000` and inspected the Locals window alongside the Warp Info window, mapping `blockIdx`/`threadIdx` to the corresponding CTA/Thread in the warp grid.

![Nsight Debugging - Locals and Warp Info](images/pic1.png)

### Nsight Systems

Profiled the executable with Nsight Systems, capturing a system-wide timeline of CPU/GPU activity for the process.

**Analysis Summary:**

![Nsight Systems Analysis Summary](images/pic2.png)

**Timeline View:**

![Nsight Systems Timeline](images/pic3.png)

### Nsight Compute

Profiled the `createVersionVisualization` kernel with Nsight Compute using Application Replay mode (Launch Capture Count = 1, Kill = Yes) to work around the OpenGL-interop memory not being replayable under the default Kernel Replay mode.

**Summary:**

![Nsight Compute Summary](images/pic4.png)

**Details:**

![Nsight Compute Details](images/pic5.png)

## Part 2.2: WebGL Check



![WebGL Report](images/pic6.png)

## Part 2.3: WebGPU Check


![WebGPU Report](images/pic7.png)

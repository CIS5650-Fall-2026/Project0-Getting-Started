Project 0 Getting Started
====================

**University of Pennsylvania, CIS 5650: GPU Programming and Architecture, Project 0**

* Amogh Amrit Mohanty
  * [LinkedIn](https://www.linkedin.com/in/amoghamritmohanty/)

* Tested on: Windows 11, AMD ryzen 7 5800h @ 3.2GHz 22GB, RTX 3080M 8389MB (Personal Laptop), CUDA compute Capability 8.6

### CUDA GL Check

I built and ran the CUDA/OpenGL interoperability check successfully. The application displays my name, GPU name, and compute capability in its title bar.

![](images/cuda-gl-check.png)

### Nsight CUDA Debugging

I used Nsight Visual Studio Edition to place a breakpoint in the CUDA kernel, inspect CUDA thread variables, and view Warp Info.

![](images/nsight-debug.png)

### Nsight Systems

I profiled the application with Nsight Systems and inspected the GPU timeline.

![](images/nsight-systems.png)

### Nsight Compute

I profiled the CUDA kernel with Nsight Compute. The application uses a continuous render loop, so application replay was used for profiling.

#### Summary

![](images/nsight-compute-summary.png)

#### Details

![](images/nsight-compute-details.png)

### WebGL

WebGL 1 and WebGL 2 are supported on my development machine.

![](images/webgl1.png)

![](images/webgl2.png)

### WebGPU

WebGPU is supported on my development machine.

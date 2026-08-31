Project 0 Getting Started
====================

**University of Pennsylvania, CIS 5650: GPU Programming and Architecture, Project 0**

* Anna (Nanru) Dai
  *  [LinkedIn](linkedin.com/in/nanru-dai-8b33a9261)
  * do not have a personal website but will do
* Tested on: Windows 11, AMD Ryzen 9 5950X 16-Core Processor, 128 GB RAM, NVIDIA GeForce RTX 3090 Ti 24 GB (personal computer)

### Anna's README

Instruction: Include screenshots, analysis, etc. (Remember, this is public, so don't put
anything here that you don't want to share with the world.)

#### CUDA GL Check

The CUDA/OpenGL interoperability test ran successfully on my machine.

![](images/cudaglcheck.png)

---

#### Nsight CUDA Debugging

I used Nsight Visual Studio Edition to debug the CUDA kernel. I placed a breakpoint at the conditional in `kernel.cu`:

```cpp
if (x <= width && y <= height) {
```
I then added the conditional breakpoint:

```index == 1350```

and verified in the Autos window that index was 1350 while inspecting the corresponding warp/thread information in Warp Info.

![](images/nsightCUDAdebugger.png)

---

#### Nsight Systems

I profiled the `cuda-gl-check` executable using Nsight Systems and inspected its execution timeline and system-level CPU/GPU activity.

###### Analysis Summary

![](images/nsightsystems-analysissummary.png)

###### Timeline

![](images/nsightsystems-timeline.png)

---

#### Nsight Compute

I launched the `cuda-gl-check` executable with Nsight Compute and profiled the CUDA kernels executed by the application.

For `cuda-gl-check`, I used:

- Replay Mode: `Application`
- Application Replay Mode: `Relaxed`

This allowed the profiling session to complete successfully.

###### Summary

![](images/nsightcompute-summary.png)

###### Details

![](images/nsightcompute-details.png)

---

#### WebGL

WebGL is supported and hardware accelerated on my machine.

![](images/webgl.png)

---

#### WebGPU

WebGPU is supported on my machine using the NVIDIA GPU.

![](images/webgpusupport.png)

---

#### CMake Changes

I did not modify either `CMakeLists.txt` file.

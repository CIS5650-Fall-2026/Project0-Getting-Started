Project 0 Getting Started
=========================

**University of Pennsylvania, CIS 5650: GPU Programming and Architecture, Project 0**

* Zachary Kelly
* Tested on: Microsoft Windows 11 Pro, AMD Ryzen 7 3700X @ 3.6 GHz, 32 GB RAM,
  NVIDIA GeForce RTX 3070 8 GB (personal computer)

## CUDA GL Check

I was able to build and run the CUDA/OpenGL check in both Debug and Release. My RTX 3070
has a CUDA compute capability of **8.6**. The two colors below represent the 8 and 6.

![CUDA GL Check running on the RTX 3070](images/cuda-gl-check.png)

## Nsight CUDA Debugging

I put a breakpoint in `createVersionVisualization` at `kernel.cu:79` and used the condition
`index == 1234`. The Autos window shows the index, and Warp Info shows the active lane. I
also tested **Next Active Warp** during the first debugging run.

![Nsight CUDA debugger with Autos and Warp Info](images/nsight-debugger.png)

## Nsight Systems

I ran a five-second trace that captured the CUDA and OpenGL activity. It recorded 421
frames with an average frame time of 6.86 ms, or about 145.9 FPS. The first few frames were
slower because OpenGL profiling was still starting up. After that, the timing was pretty
consistent.

![Nsight Systems timeline](images/nsight-systems.png)

## Nsight Compute

I used application replay to profile `createVersionVisualization`. The kernel took 9.79 us.
Compute throughput was 26.01%, while memory throughput was 62.28%, so this kernel is using
memory more heavily than compute. The launch used 2,500 blocks, 256 threads per block, and
16 registers per thread.

![Nsight Compute summary](images/nsight-compute-summary.png)

![Nsight Compute details](images/nsight-compute-details.png)

## WebGL

![WebGL report](images/webgl-report.png)

## WebGPU

![WebGPU report](images/webgpu-report.png)

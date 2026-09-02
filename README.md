Project 0 Getting Started
====================

**University of Pennsylvania, CIS 5650: GPU Programming and Architecture, Project 0**

* Stephen Gavin Sears
  * [LinkedIn](https://www.linkedin.com/in/gavin-sears-536a1b285), [personal website](https://gavin-sears.github.io/sgavinsears/index.html)
* Tested on: Windows 11, i9-14900HX @ 2.20GHz 32GB, RTX 4090 Laptop 16GB, Compute Capability 8.9 (Personal Computer)

### Build Project and Run CUDA GL Check

![GL Check window running with custom name in title bar](images/NameWindow.png)

I built the project cuda-gl-check using Visual Studio 2022. This is a running debug build that has a custom name on the title bar.

### Nsight Debugger

![Warp info and autos windows showing matching CTA and thread focus during debug session](images/WarpInfoAndAutos.png)

In the previously mentioned cuda-gl-check app, I ran the Nsight debugger with a breakpoint on line 79 of kernel.cu, with a condition that looked for the thread with the index 1010. As you can see, the Autos window stopped at the correct location. Additionally, the warp info window corroborates this information, giving us the same block number (CTA means cooperative thread array, which is a block), and a yellow arrow at our desired thread.

### Nsight Systems

![Summary of report on GL Check](images/AnalysisSummary.png)
![Timeline view of CUDA API calls and kernel launches](images/TimelineView.png)

Here we use the Nsight Systems application to profile the app and generate a report. The analysis summary gives us an overview of the profiling run, which includes target machine and number of events collected. The timeline puts these events on a chronological view, showing CUDA API calls and kernel launches. As with previous examples, this is running in a debug build of the cuda-gl-check app.

### Nsight Compute

![The summary page of an Nsight Compute report, showing info for the profiled kernels](images/NsightComputeReportSummary.png)
![The details page of an Nsight Compute report, showing metrics for a single kernel launch](images/NsightComputeReportDetails.png)

Finally, I profiled the same application with Nsight Compute. Where Nsight Systems gives a timeline of when work happened across the whole program, Nsight Compute reports hardware-level metrics, memory throughput, and resource usage for kernel launches. The Summary page lists the profiled kernel launches along with top-level performance figures, and the details page breaks a single launch down section by section. Both pages confirm the profiler attached successfully and collected metrics from the GPU.

### WebGL Compatibility

![WebGL Report showing that the browser supports WebGL 1](images/ChromeWebGLReport.png)
![Chrome GPU report showing that WebGL is hardware accelerated](images/ChromeGPUReport.png)

These pages, viewed in Google Chrome, confirm that the browser can run WebGL content. The WebGL Report shows the supported version along with the renderer's reported capabilities. The chrome://gpu page confirms that WebGL is hardware accelerated as opposed to software rendering. This means graphics work is being handed to the GPU rather than emulated on the CPU.

### WebGPU Compatibility

![WebGPU report showing that the Lovelace architecture is detected, and WebGPU is working](images/WebGPUReport.png)

The WebGPU Report page confirms that WebGPU is available in the browser and reports the adapter it selected. The Adapter Info section identifies the GPU vendor and architecture, and the Limits and Features tables list what the adapter supports. These available features confirm the browser can run WebGPU compute and rendering on this machine.
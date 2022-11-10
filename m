From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: update the default 11.7 -> 11.8
Date: Thu, 10 Nov 2022 14:27:09 +0000
Message-ID: <200435.c1310364499@nixpkgs.nixlore.dev>
In-Reply-To: <200435@nixpkgs.nixlore.dev>
References: <200435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200435#issuecomment-1310364499
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 200435` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- cudaPackages.nvidia_driver
- truecrack-cuda

  9 packages failed to build:

- mathematica-cuda
- python310Packages.jaxlibWithCuda
- python310Packages.numbaWithCuda
- python310Packages.pyrealsense2WithCuda
- python310Packages.tensorflowWithCuda
- python39Packages.jaxlibWithCuda
- python39Packages.numbaWithCuda
- python39Packages.pyrealsense2WithCuda
- python39Packages.tensorflowWithCuda

  59 packages built:

- colmapWithCuda
- cudaPackages.cuda_cccl
- cudaPackages.cuda_cudart
- cudaPackages.cuda_cuobjdump
- cudaPackages.cuda_cupti
- cudaPackages.cuda_cuxxfilt
- cudaPackages.cuda_demo_suite
- cudaPackages.cuda_documentation
- cudaPackages.cuda_gdb
- cudaPackages.cuda_memcheck
- cudaPackages.cuda_nsight
- cudaPackages.cuda_nvcc
- cudaPackages.cuda_nvdisasm
- cudaPackages.cuda_nvml_dev
- cudaPackages.cuda_nvprof
- cudaPackages.cuda_nvprune
- cudaPackages.cuda_nvrtc
- cudaPackages.cuda_nvtx
- cudaPackages.cuda_nvvp
- cudaPackages.cuda_profiler_api
- cudaPackages.cuda_sanitizer_api
- cudatoolkit (cudaPackages.cudatoolkit ,cudatoolkit_11)
- cudaPackages.cudnn (cudaPackages.cudnn_8_6_0)
- cudaPackages.cutensor
- cudaPackages.fabricmanager
- cudaPackages.libcublas
- cudaPackages.libcufft
- cudaPackages.libcufile
- cudaPackages.libcurand
- cudaPackages.libcusolver
- cudaPackages.libcusparse
- cudaPackages.libnpp
- cudaPackages.libnvidia_nscq
- cudaPackages.libnvjpeg
- cudaPackages.nccl
- cudaPackages.nsight_compute
- cudaPackages.nsight_systems
- cudaPackages.nvidia_fs
- forge
- gpu-burn
- gromacsCudaMpi
- gwe
- katagoWithCuda
- librealsenseWithCuda
- magma
- nvtop
- nvtop-nvidia
- python310Packages.TheanoWithCuda
- python310Packages.cupy
- python310Packages.pycuda
- python310Packages.pynvml
- python310Packages.torchWithCuda
- python39Packages.TheanoWithCuda
- python39Packages.cupy
- python39Packages.pycuda
- python39Packages.pynvml
- python39Packages.torchWithCuda
- xgboostWithCuda
- xpraWithNvenc

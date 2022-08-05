From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudatoolkit_11_7: init at 11.7.0
Date: Fri, 05 Aug 2022 03:09:29 +0000
Message-ID: <179912.c1205994509@nixpkgs.nixlore.dev>
In-Reply-To: <179912@nixpkgs.nixlore.dev>
References: <179912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179912#issuecomment-1205994509
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 179912` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- cudaPackages.nvidia_driver
- truecrack-cuda

  5 packages failed to build:

- cudaPackages.cuda-samples
- ethminer (ethminer-cuda)
- mathematica-cuda
- python310Packages.cupy
- python39Packages.cupy

  63 packages built:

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
- cudaPackages.cuda_sanitizer_api
- cudatoolkit (cudaPackages.cudatoolkit ,cudatoolkit_11)
- cudaPackages.cudnn (cudaPackages.cudnn_8_4_0)
- cudaPackages.cudnn_8_3_2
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
- python310Packages.numbaWithCuda
- python310Packages.pycuda
- python310Packages.pynvml
- python310Packages.pyrealsense2WithCuda
- python310Packages.pytorchWithCuda
- python310Packages.tensorflowWithCuda
- python39Packages.TheanoWithCuda
- python39Packages.numbaWithCuda
- python39Packages.pycuda
- python39Packages.pynvml
- python39Packages.pyrealsense2WithCuda
- python39Packages.pytorchWithCuda
- python39Packages.tensorflowWithCuda
- xgboostWithCuda
- xpraWithNvenc

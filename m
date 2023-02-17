From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12: 12.0.0 -> 12.0.1
Date: Fri, 17 Feb 2023 03:05:37 +0000
Message-ID: <215229.c1434032817@nixpkgs.nixlore.dev>
In-Reply-To: <215229@nixpkgs.nixlore.dev>
References: <215229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215229#issuecomment-1434032817
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 215229` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- cudaPackages.nvidia_driver
- python310Packages.distrax
- python310Packages.mask-rcnn
- python310Packages.optuna
- python310Packages.rl-coach
- python310Packages.rlax
- truecrack-cuda

  11 packages failed to build:

- mathematica-cuda
- python310Packages.dalle-mini
- python310Packages.dm-sonnet
- python310Packages.elegy
- python310Packages.jaxlibWithCuda
- python310Packages.scikit-tda
- python310Packages.tensorflow-datasets
- python310Packages.tensorflowWithCuda
- python310Packages.treex
- python311Packages.jaxlibWithCuda
- xgboostWithCuda

  80 packages built:

- colmapWithCuda
- cudaPackages.cuda-samples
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
- cudaPackages.cudnn (cudaPackages.cudnn_8_7_0)
- cudaPackages.cudnn_8_6_0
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
- gpt2tc
- gpu-burn
- gromacsCudaMpi
- gwe
- hip-nvidia
- katagoWithCuda
- librealsenseWithCuda
- libtensorflow
- magma (magma-cuda)
- nvtop
- nvtop-nvidia
- python310Packages.TheanoWithCuda
- python310Packages.baselines
- python310Packages.cupy
- python310Packages.edward
- python310Packages.flax
- python310Packages.gpt-2-simple
- python310Packages.n3fit
- python310Packages.numbaWithCuda
- python310Packages.pot
- python310Packages.pycuda
- python310Packages.pymanopt
- python310Packages.pynvml
- python310Packages.pyrealsense2WithCuda
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tensorflow-probability
- python310Packages.tflearn
- python310Packages.torchWithCuda
- python310Packages.trfl
- python310Packages.umap-learn
- python310Packages.vqgan-jax
- python311Packages.TheanoWithCuda
- python311Packages.cupy
- python311Packages.pycuda
- python311Packages.pynvml
- python311Packages.pyrealsense2WithCuda
- tests.pkg-config.defaultPkgConfigPackages.tensorflow
- tts
- xpraWithNvenc

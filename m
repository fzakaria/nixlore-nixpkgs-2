From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Tue, 15 Mar 2022 04:59:37 +0000
Message-ID: <153542.c1067565167@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#issuecomment-1067565167
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 153542` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  48 packages failed to build:

- cudatoolkit (cudaPackages.cudatoolkit_10 ,cudatoolkit_10 ,cudatoolkit_10_2)
- cudatoolkit_10_1 (cudaPackages.cudatoolkit_10_1)
- cudatoolkit_11_6 (cudaPackages.cudatoolkit_11_6)
- cudnn (cudnn_7_6_cudatoolkit_10 ,cudnn_7_6_cudatoolkit_10_2)
- cudnn_7_4_cudatoolkit_10_0
- cudnn_8_1_cudatoolkit_11 (cudnn_8_1_cudatoolkit_11_2)
- cudnn_8_1_cudatoolkit_11_0
- cudnn_8_1_cudatoolkit_11_1
- cudnn_8_3_cudatoolkit_11 (cudnn_8_3_cudatoolkit_11_5)
- cudnn_8_3_cudatoolkit_11_0
- cudnn_8_3_cudatoolkit_11_1
- cudnn_8_3_cudatoolkit_11_2
- cudnn_8_3_cudatoolkit_11_3
- cudnn_8_3_cudatoolkit_11_4
- cutensor (cutensor_cudatoolkit_10 ,cutensor_cudatoolkit_10_2)
- cutensor_cudatoolkit_10_1
- cutensor_cudatoolkit_11 (cutensor_cudatoolkit_11_4)
- cutensor_cudatoolkit_11_0
- cutensor_cudatoolkit_11_1
- cutensor_cudatoolkit_11_2
- cutensor_cudatoolkit_11_3
- ethminer (ethminer-cuda)
- forge
- gpu-burn
- gromacsCudaMpi
- gwe
- katagoWithCuda
- librealsenseWithCuda
- magma
- nccl (nccl_cudatoolkit_10)
- nccl_cudatoolkit_11
- nvtop
- python310Packages.TheanoWithCuda
- python310Packages.cupy
- python310Packages.jaxlibWithCuda
- python310Packages.pycuda
- python310Packages.pynvml
- python310Packages.pyrealsense2WithCuda
- python39Packages.TheanoWithCuda
- python39Packages.cupy
- python39Packages.jaxlibWithCuda
- python39Packages.pycuda
- python39Packages.pynvml
- python39Packages.pyrealsense2WithCuda
- python39Packages.pytorchWithCuda
- python39Packages.tensorflowWithCuda
- truecrack-cuda
- xpraWithNvenc

  8 packages built:

- colmapWithCuda
- cudatoolkit_10_0 (cudaPackages.cudatoolkit_10_0)
- cudatoolkit_11 (cudaPackages.cudatoolkit_11 ,cudatoolkit_11_4)
- cudatoolkit_11_0 (cudaPackages.cudatoolkit_11_0)
- cudatoolkit_11_1 (cudaPackages.cudatoolkit_11_1)
- cudatoolkit_11_2 (cudaPackages.cudatoolkit_11_2)
- cudatoolkit_11_3 (cudaPackages.cudatoolkit_11_3)
- cudatoolkit_11_5 (cudaPackages.cudatoolkit_11_5)

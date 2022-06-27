From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudatoolkit: switch to autoPatchelf
Date: Mon, 27 Jun 2022 23:43:07 +0000
Message-ID: <178440.c1168041287@nixpkgs.nixlore.dev>
In-Reply-To: <178440@nixpkgs.nixlore.dev>
References: <178440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178440#issuecomment-1168041287
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 178440` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.caffeWithCuda
- truecrack-cuda

  5 packages failed to build:

- caffeWithCuda
- ethminer (ethminer-cuda)
- gpu-screen-recorder
- gpu-screen-recorder-gtk
- python39Packages.caffeWithCuda

  33 packages built:

- colmapWithCuda
- cudaPackages.cuda-samples
- cudatoolkit (cudaPackages.cudatoolkit ,cudatoolkit_11)
- cudaPackages.cutensor
- cudaPackages.nccl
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
- python310Packages.jaxlibWithCuda
- python310Packages.numbaWithCuda
- python310Packages.pycuda
- python310Packages.pynvml
- python310Packages.pyrealsense2WithCuda
- python310Packages.pytorchWithCuda
- python39Packages.TheanoWithCuda
- python39Packages.cupy
- python39Packages.jaxlibWithCuda
- python39Packages.numbaWithCuda
- python39Packages.pycuda
- python39Packages.pynvml
- python39Packages.pyrealsense2WithCuda
- python39Packages.pytorchWithCuda
- python39Packages.tensorflowWithCuda
- xgboostWithCuda
- xpraWithNvenc

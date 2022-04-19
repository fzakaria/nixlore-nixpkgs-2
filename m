From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix python3Packages.jaxlibWithCuda
Date: Tue, 19 Apr 2022 06:04:30 +0000
Message-ID: <169279.c1102127004@nixpkgs.nixlore.dev>
In-Reply-To: <169279@nixpkgs.nixlore.dev>
References: <169279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169279#issuecomment-1102127004
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169279` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- truecrack-cuda

  15 packages failed to build:

- colmapWithCuda
- ethminer (ethminer-cuda)
- forge
- gpu-burn
- gromacsCudaMpi
- katagoWithCuda
- librealsenseWithCuda
- magma
- python310Packages.cupy
- python310Packages.pyrealsense2WithCuda
- python310Packages.pytorchWithCuda
- python39Packages.cupy
- python39Packages.pyrealsense2WithCuda
- python39Packages.pytorchWithCuda
- xpraWithNvenc

  12 packages built:

- cudatoolkit
- gwe
- nvtop
- python310Packages.TheanoWithCuda
- python310Packages.jaxlibWithCuda
- python310Packages.pycuda
- python310Packages.pynvml
- python39Packages.TheanoWithCuda
- python39Packages.jaxlibWithCuda
- python39Packages.numbaWithCuda
- python39Packages.pycuda
- python39Packages.pynvml

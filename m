From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudatoolkit_11, cudnn_cudatoolkit_11: 11.1 -> 11.2
Date: Wed, 10 Feb 2021 12:54:49 +0000
Message-ID: <112648.c776686950@nixpkgs.nixlore.dev>
In-Reply-To: <112648@nixpkgs.nixlore.dev>
References: <112648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112648#issuecomment-776686950
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112648` at f1db117b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.tensorflowWithCuda

  9 packages failed to build:

- colmapWithCuda
- cudatoolkit_11 (cudaPackages.cudatoolkit_11 ,cudatoolkit_11_2)
- cudatoolkit_11_1 <https://gist.github.com/2f91dc9d24cf32a7afea338d9ea1a74d>
- cudnn_cudatoolkit_11 (cudnn_cudatoolkit_11_2)
- cudnn_cudatoolkit_11_0
- cudnn_cudatoolkit_11_1
- nccl_cudatoolkit_11
- python37Packages.tensorflowWithCuda
- python38Packages.tensorflowWithCuda

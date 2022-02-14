From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn: init cudnn_8_3 at 8.3.0
Date: Mon, 14 Feb 2022 22:16:16 +0000
Message-ID: <158218.c1039626504@nixpkgs.nixlore.dev>
In-Reply-To: <158218@nixpkgs.nixlore.dev>
References: <158218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158218#issuecomment-1039626504
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 158218` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- cudnn_cudatoolkit_11 (cudnn_cudatoolkit_11_4)
- cudnn_cudatoolkit_11_0
- katagoWithCuda
- python310Packages.cupy
- python39Packages.cupy
- python39Packages.tensorflowWithCuda

  5 packages built:

- cudnn_cudatoolkit_11_1
- cudnn_cudatoolkit_11_2
- cudnn_cudatoolkit_11_3
- python310Packages.jaxlibWithCuda
- python39Packages.jaxlibWithCuda

From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nccl: 2.12.10-1 -> 2.16.5-1
Date: Tue, 21 Feb 2023 02:15:48 +0000
Message-ID: <215549.c1437767784@nixpkgs.nixlore.dev>
In-Reply-To: <215549@nixpkgs.nixlore.dev>
References: <215549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215549#issuecomment-1437767784
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 215549` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python310Packages.tensorflowWithCuda

  6 packages built:

- cudaPackages.nccl
- python310Packages.cupy
- python310Packages.jaxlibWithCuda
- python310Packages.torchWithCuda
- python311Packages.cupy
- python311Packages.jaxlibWithCuda

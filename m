From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: fix for cuda_profiler_api.h for CUDA 11.8+
Date: Thu, 02 Mar 2023 18:15:58 +0000
Message-ID: <219200.c1452328489@nixpkgs.nixlore.dev>
In-Reply-To: <219200@nixpkgs.nixlore.dev>
References: <219200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219200#issuecomment-1452328489
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 219200` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- magma_2_6_2

  2 packages built:

- magma (magma-cuda ,magma_2_7_1)
- python310Packages.torchWithCuda

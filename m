From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneDNN: 1.5.1 -> 1.6
Date: Fri, 07 Aug 2020 14:14:11 +0000
Message-ID: <94420.c670538468@nixpkgs.nixlore.dev>
In-Reply-To: <94420@nixpkgs.nixlore.dev>
References: <94420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94420#issuecomment-670538468
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 94420` [1](https://github.com/Mic92/nixpkgs-review)

  2 package marked as broken and skipped:
- python37Packages.pyro-ppl
  - python38Packages.pyro-ppl

  2 package failed to build:
- python37Packages.tensorboardx
  - python38Packages.tensorboardx

  19 package built:
- oneDNN
  - python37Packages.ignite
  - python37Packages.pytorch (python37Packages.pytorchWithoutCuda)
  - python37Packages.pytorch-metric-learning
  - python37Packages.pytorchWithCuda
  - python37Packages.pywick
  - python37Packages.skorch
  - python37Packages.tensorly
  - python37Packages.torchgpipe
  - python37Packages.torchvision
  - python38Packages.ignite
  - python38Packages.pytorch (python38Packages.pytorchWithoutCuda)
  - python38Packages.pytorch-metric-learning
  - python38Packages.pytorchWithCuda
  - python38Packages.pywick
  - python38Packages.skorch
  - python38Packages.tensorly
  - python38Packages.torchgpipe
  - python38Packages.torchvision

From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12: 12.0.0 -> 12.0.1
Date: Thu, 16 Feb 2023 21:44:39 +0000
Message-ID: <215229.c1433752781@nixpkgs.nixlore.dev>
In-Reply-To: <215229@nixpkgs.nixlore.dev>
References: <215229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215229#issuecomment-1433752781
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 215229` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- python310Packages.distrax
- python310Packages.mask-rcnn
- python310Packages.optuna
- python310Packages.rl-coach
- python310Packages.rlax

  11 packages failed to build:

- python310Packages.dalle-mini
- python310Packages.dm-sonnet
- python310Packages.elegy
- python310Packages.jaxlibWithCuda
- python310Packages.pymanopt
- python310Packages.scikit-tda
- python310Packages.tensorflow-datasets
- python310Packages.tensorflowWithCuda
- python310Packages.torchWithCuda
- python310Packages.treex
- python311Packages.jaxlibWithCuda

  16 packages built:

- gpt2tc
- libtensorflow
- magma (magma-cuda)
- python310Packages.baselines
- python310Packages.edward
- python310Packages.flax
- python310Packages.gpt-2-simple
- python310Packages.n3fit
- python310Packages.pot
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tensorflow-probability
- python310Packages.tflearn
- python310Packages.trfl
- python310Packages.umap-learn
- python310Packages.vqgan-jax
- tests.pkg-config.defaultPkgConfigPackages.tensorflow

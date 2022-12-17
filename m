From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Sat, 17 Dec 2022 05:25:50 +0000
Message-ID: <205351.c1356051087@nixpkgs.nixlore.dev>
In-Reply-To: <205351@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#issuecomment-1356051087
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 205351` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python310Packages.mask-rcnn
- python310Packages.optuna
- python310Packages.rl-coach
- python39Packages.mask-rcnn
- python39Packages.optuna
- python39Packages.rl-coach

  28 packages failed to build:

- gpt2tc
- python310Packages.distrax
- python310Packages.dm-sonnet
- python310Packages.elegy
- python310Packages.pot
- python310Packages.rlax
- python310Packages.tensorflow-datasets
- python39Packages.baselines
- python39Packages.dalle-mini
- python39Packages.distrax
- python39Packages.dm-sonnet
- python39Packages.edward
- python39Packages.elegy
- python39Packages.flax
- python39Packages.gpt-2-simple
- python39Packages.pot
- python39Packages.pymanopt
- python39Packages.rlax
- python39Packages.scikit-tda
- python39Packages.tensorflow (python39Packages.tensorflow-build ,python39Packages.tensorflowWithoutCuda)
- python39Packages.tensorflow-datasets
- python39Packages.tensorflow-probability
- python39Packages.tensorflowWithCuda
- python39Packages.tflearn
- python39Packages.treex
- python39Packages.trfl
- python39Packages.umap-learn
- python39Packages.vqgan-jax

  22 packages built:

- libtensorflow
- magma
- python310Packages.baselines
- python310Packages.dalle-mini
- python310Packages.edward
- python310Packages.flax
- python310Packages.gpt-2-simple
- python310Packages.jaxlibWithCuda
- python310Packages.pymanopt
- python310Packages.scikit-tda
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tensorflow-probability
- python310Packages.tensorflowWithCuda
- python310Packages.tflearn
- python310Packages.torchWithCuda
- python310Packages.treex
- python310Packages.trfl
- python310Packages.umap-learn
- python310Packages.vqgan-jax
- python39Packages.jaxlibWithCuda
- python39Packages.torchWithCuda
- tts

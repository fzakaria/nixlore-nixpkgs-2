From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jax/jaxlib upgrade
Date: Wed, 14 Jun 2023 04:10:46 +0000
Message-ID: <237648.c1590436056@nixpkgs.nixlore.dev>
In-Reply-To: <237648@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648#issuecomment-1590436056
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 237648` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  36 packages marked as broken and skipped:

- python310Packages.aeppl
- python310Packages.aesara
- python310Packages.arviz
- python310Packages.augmax
- python310Packages.bambi
- python310Packages.blackjax
- python310Packages.chex
- python310Packages.dalle-mini
- python310Packages.distrax
- python310Packages.dm-haiku
- python310Packages.dm-sonnet
- python310Packages.elegy
- python310Packages.flax
- python310Packages.jaxlib
- python310Packages.jaxlib-build
- python310Packages.jaxlibWithoutCuda
- python310Packages.jaxopt
- python310Packages.jmp
- python310Packages.n3fit
- python310Packages.numpyro
- python310Packages.objax
- python310Packages.optax
- python310Packages.optuna
- python310Packages.pymc
- python310Packages.pytensor
- python310Packages.rlax
- python310Packages.scikit-tda
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-probability
- python310Packages.treeo
- python310Packages.treex
- python310Packages.trfl
- python310Packages.vqgan-jax
- python311Packages.jaxlib
- python311Packages.jaxlib-build
- python311Packages.jaxlibWithoutCuda

  1 package failed to build:

- python310Packages.textnets

  25 packages built:

- bazel-watcher
- libtensorflow
- openai-full
- python310Packages.baselines
- python310Packages.ctranslate2
- python310Packages.edward
- python310Packages.fastai
- python310Packages.gpt-2-simple
- python310Packages.jax
- python310Packages.jaxlib-bin
- python310Packages.k-diffusion
- python310Packages.langchain
- python310Packages.ml-dtypes
- python310Packages.pot
- python310Packages.skrl
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-transformers
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.textacy
- python310Packages.tflearn
- python310Packages.umap-learn
- python310Packages.wandb
- python311Packages.ml-dtypes
- wyoming-faster-whisper

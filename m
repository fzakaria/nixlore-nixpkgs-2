From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Sat, 06 Aug 2022 02:57:48 +0000
Message-ID: <184395.c1207132976@nixpkgs.nixlore.dev>
In-Reply-To: <184395@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#issuecomment-1207132976
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 184395` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  34 packages marked as broken and skipped:

- python310Packages.aeppl
- python310Packages.aesara
- python310Packages.arviz
- python310Packages.augmax
- python310Packages.chex
- python310Packages.dalle-mini
- python310Packages.distrax
- python310Packages.dm-sonnet
- python310Packages.elegy
- python310Packages.flax
- python310Packages.objax
- python310Packages.optax
- python310Packages.pymc
- python310Packages.rlax
- python310Packages.tensorflow-datasets
- python310Packages.treex
- python310Packages.vqgan-jax
- python39Packages.aeppl
- python39Packages.aesara
- python39Packages.arviz
- python39Packages.augmax
- python39Packages.chex
- python39Packages.dalle-mini
- python39Packages.distrax
- python39Packages.dm-sonnet
- python39Packages.elegy
- python39Packages.flax
- python39Packages.objax
- python39Packages.optax
- python39Packages.pymc
- python39Packages.rlax
- python39Packages.tensorflow-datasets
- python39Packages.treex
- python39Packages.vqgan-jax

  10 packages failed to build:

- python310Packages.dm-haiku
- python310Packages.jax
- python310Packages.jmp
- python310Packages.numpyro
- python310Packages.treeo
- python39Packages.dm-haiku
- python39Packages.jax
- python39Packages.jmp
- python39Packages.numpyro
- python39Packages.treeo

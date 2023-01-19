From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dm-tree: Fix build
Date: Thu, 19 Jan 2023 23:56:36 +0000
Message-ID: <211301.c1397757442@nixpkgs.nixlore.dev>
In-Reply-To: <211301@nixpkgs.nixlore.dev>
References: <211301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211301#issuecomment-1397757442
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211301` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.distrax
- python310Packages.rlax

  16 packages failed to build:

- python310Packages.bsuite
- python310Packages.chex
- python310Packages.dalle-mini
- python310Packages.dm-env
- python310Packages.dm-sonnet
- python310Packages.elegy
- python310Packages.flax
- python310Packages.optax
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-probability
- python310Packages.treex
- python310Packages.trfl
- python310Packages.vqgan-jax
- python311Packages.chex
- python311Packages.dm-env
- python311Packages.optax

  2 packages built:

- python310Packages.dm-tree
- python311Packages.dm-tree

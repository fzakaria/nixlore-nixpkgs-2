From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Wed, 26 Jan 2022 04:09:56 +0000
Message-ID: <156808.c1021843612@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1021843612
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 156808` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- python310Packages.dm-haiku
- python310Packages.elegy
- python310Packages.flax
- python310Packages.objax
- python310Packages.optax
- python310Packages.treex
- python39Packages.objax

  11 packages built:

- python310Packages.chex
- python310Packages.jmp
- python310Packages.treeo
- python39Packages.chex
- python39Packages.dm-haiku
- python39Packages.elegy
- python39Packages.flax
- python39Packages.jmp
- python39Packages.optax
- python39Packages.treeo
- python39Packages.treex

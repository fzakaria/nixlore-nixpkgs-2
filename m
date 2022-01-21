From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: 0.2.26 -> 0.2.27
Date: Fri, 21 Jan 2022 00:05:12 +0000
Message-ID: <155547.c1018034810@nixpkgs.nixlore.dev>
In-Reply-To: <155547@nixpkgs.nixlore.dev>
References: <155547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155547#issuecomment-1018034810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 155547` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build and already failed to build on hydra master:

- python310Packages.dm-haiku: log was empty
- python310Packages.elegy: log was empty
- python310Packages.flax: log was empty
- python310Packages.objax: log was empty
- python310Packages.optax: log was empty
- python310Packages.treex: log was empty

  5 packages failed to build and are new build failures:

- python310Packages.chex: log was empty
- python310Packages.jax: plain log <https://termbin.com/wud7>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/956fb3cf8cf2e4dcedb59ba73e4153dc/raw/index.html>
- python310Packages.jmp: log was empty
- python310Packages.treeo: log was empty
- python39Packages.objax: log was empty

9 packages built:

- python39Packages.chex
- python39Packages.dm-haiku
- python39Packages.elegy
- python39Packages.flax
- python39Packages.jax
- python39Packages.jmp
- python39Packages.optax
- python39Packages.treeo
- python39Packages.treex

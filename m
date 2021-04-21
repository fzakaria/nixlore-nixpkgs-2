From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightgear, simgear: 2020.4.{4,6} -> 2020.4.8
Date: Wed, 21 Apr 2021 03:19:44 +0000
Message-ID: <119763.c823748140@nixpkgs.nixlore.dev>
In-Reply-To: <119763@nixpkgs.nixlore.dev>
References: <119763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119763#issuecomment-823748140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strange... when I run `nix-review` I get the following error:
>
> ```
> hash mismatch in fixed-output derivation '/nix/store/pk6dsphvhbnj2lqykdrrma8988dk9vvf-simgear-2020.3.8.tar.bz2':
>   wanted: sha256:0rvmg7dy4vlqqaqdfakfrh0yxaj3dlfawqsi88zbgfqgsdbicxsi
>   got:    sha256:1vc97w0kvchxzlf0v7nn1fzx7pi0ih29cdqd6r7rg1y6parqa6i5
> ```
WOM
---
This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on
 a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119763` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- simgear

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: fix editor crashing
Date: Mon, 25 Jul 2022 12:22:26 +0000
Message-ID: <182643.c1193980293@nixpkgs.nixlore.dev>
In-Reply-To: <182643@nixpkgs.nixlore.dev>
References: <182643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182643#issuecomment-1193980293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 182643` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- hedgedoc
- uivonim
- vieb
- yarn2nix

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

hedgedoc:

When evaluating attribute ‘hedgedoc’:
warning: EvalError
Cannot evaluate attribute ‘hedgedoc’ in ‘/nix/store/7n5k8glkfw19zn14g0apnrl507sm155l-nixpkgs’.

uivonim:

When evaluating attribute ‘uivonim’:
warning: EvalError
Cannot evaluate attribute ‘uivonim’ in ‘/nix/store/7n5k8glkfw19zn14g0apnrl507sm155l-nixpkgs’.

vieb:

When evaluating attribute ‘vieb’:
warning: EvalError
Cannot evaluate attribute ‘vieb’ in ‘/nix/store/7n5k8glkfw19zn14g0apnrl507sm155l-nixpkgs’.

yarn2nix:

When evaluating attribute ‘yarn2nix’:
warning: EvalError
Cannot evaluate attribute ‘yarn2nix’ in ‘/nix/store/7n5k8glkfw19zn14g0apnrl507sm155l-nixpkgs’.

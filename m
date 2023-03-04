From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.11.9 -> 3.11.10
Date: Sat, 04 Mar 2023 20:19:45 +0000
Message-ID: <219560.c1454863499@nixpkgs.nixlore.dev>
In-Reply-To: <219560@nixpkgs.nixlore.dev>
References: <219560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219560#issuecomment-1454863499
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 219560` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

rabbitmq-server:

warning: EvalError
Cannot evaluate attribute ‘rabbitmq-server’ in ‘/nix/store/b0n1fr8py2rsy02b9xbhnrdm8f9q9qlw-nixpkgs’.

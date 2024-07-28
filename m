From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Sun, 28 Jul 2024 08:30:32 +0000
Message-ID: <219942.c2254393773@nixpkgs.nixlore.dev>
In-Reply-To: <219942@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#issuecomment-2254393773
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 219942` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

2 packages built:

- druid
- nixpkgs-manual

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

nixpkgs-manual:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

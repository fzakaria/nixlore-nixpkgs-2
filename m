From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: disable flaky test
Date: Thu, 11 Mar 2021 09:21:42 +0000
Message-ID: <115847.c796593798@nixpkgs.nixlore.dev>
In-Reply-To: <115847@nixpkgs.nixlore.dev>
References: <115847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115847#issuecomment-796593798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115847` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- git
- gitFull

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

git:

warning: EvalError
Cannot evaluate attribute ‘git’ in ‘/nix/store/ssb61dgvrasr1dcix61gm1lzrivk5rvv-nixpkgs’.

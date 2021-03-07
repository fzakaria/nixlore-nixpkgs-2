From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccache: add dist-server build
Date: Sun, 07 Mar 2021 18:29:37 +0000
Message-ID: <115320.c792329467@nixpkgs.nixlore.dev>
In-Reply-To: <115320@nixpkgs.nixlore.dev>
References: <115320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115320#issuecomment-792329467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115320` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- sccache: plain log <https://termbin.com/1udo>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/bf41882db4b5608544ccdb4bafaea9fd/raw/index.html>

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

sccache:

warning: EvalError
Cannot evaluate attribute ‘sccache’ in ‘/nix/store/r52yc2n84lbmpnr2iiak86mlrclsc1sf-nixpkgs’.

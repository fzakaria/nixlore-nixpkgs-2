From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmltermwidget: 2018-11-24 -> unstable-2022-01-09
Date: Fri, 21 Jul 2023 13:03:12 +0000
Message-ID: <244503.c1645554032@nixpkgs.nixlore.dev>
In-Reply-To: <244503@nixpkgs.nixlore.dev>
References: <244503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244503#issuecomment-1645554032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 244503` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- calyx-vpn
- cool-retro-term
- libsForQt5.qmlkonsole (plasma5Packages.qmlkonsole)
- libsForQt5.qmltermwidget (plasma5Packages.qmltermwidget)
- libsForQt5.station (plasma5Packages.station)
- riseup-vpn

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

calyx-vpn:

warning: EvalError
Cannot evaluate attribute ‘calyx-vpn’ in ‘/nix/store/3k4vy644vlk8d29shdbf66164hqfjm0k-nixpkgs’.

cool-retro-term:

warning: EvalError
Cannot evaluate attribute ‘cool-retro-term’ in ‘/nix/store/3k4vy644vlk8d29shdbf66164hqfjm0k-nixpkgs’.

libsForQt5.qmlkonsole:

warning: EvalError
Cannot evaluate attribute ‘libsForQt5.qmlkonsole’ in ‘/nix/store/3k4vy644vlk8d29shdbf66164hqfjm0k-nixpkgs’.

libsForQt5.qmltermwidget:

warning: EvalError
Cannot evaluate attribute ‘libsForQt5.qmltermwidget’ in ‘/nix/store/3k4vy644vlk8d29shdbf66164hqfjm0k-nixpkgs’.

libsForQt5.station:

warning: EvalError
Cannot evaluate attribute ‘libsForQt5.station’ in ‘/nix/store/3k4vy644vlk8d29shdbf66164hqfjm0k-nixpkgs’.

riseup-vpn:

warning: EvalError
Cannot evaluate attribute ‘riseup-vpn’ in ‘/nix/store/3k4vy644vlk8d29shdbf66164hqfjm0k-nixpkgs’.

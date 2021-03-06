From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 3.15.2 -> 3.15.5
Date: Sat, 06 Mar 2021 03:55:34 +0000
Message-ID: <115193.c791860279@nixpkgs.nixlore.dev>
In-Reply-To: <115193@nixpkgs.nixlore.dev>
References: <115193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115193#issuecomment-791860279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115193` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- gnome3.gnome-terminal

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gnome3.gnome-terminal:

warning: EvalError
Cannot evaluate attribute ‘gnome3.gnome-terminal’ in ‘/nix/store/vi05s3qxs8zdh9dx68y2y3a5c4agm86g-nixpkgs’.

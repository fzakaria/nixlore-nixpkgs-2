From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Babel: 2.7.0 -> 2.9.0
Date: Tue, 09 Mar 2021 13:35:31 +0000
Message-ID: <115403.c793906753@nixpkgs.nixlore.dev>
In-Reply-To: <115403@nixpkgs.nixlore.dev>
References: <115403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115403#issuecomment-793906753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115403` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages built:

- home-assistant
- jitsi
- nixfmt
- pdftk
- python38Packages.Babel
- python39Packages.Babel
- shellcheck

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

jitsi:

warning: EvalError
Cannot evaluate attribute ‘jitsi’ in ‘/nix/store/70np9q2y65vpvzgqmvq3pjg43k0xdj4q-nixpkgs’.

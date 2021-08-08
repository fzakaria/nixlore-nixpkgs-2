From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.flufl_lock: 5.0.5 -> 5.1
Date: Sun, 08 Aug 2021 18:35:11 +0000
Message-ID: <133162.c894837329@nixpkgs.nixlore.dev>
In-Reply-To: <133162@nixpkgs.nixlore.dev>
References: <133162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133162#issuecomment-894837329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 133162` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and already failed to build on hydra master:

- mailman: log was empty
- python38Packages.mailman: log was empty
- python38Packages.mailman-hyperkitty: log was empty
- python39Packages.mailman: log was empty
- python39Packages.mailman-hyperkitty: log was empty

8 packages built:

- mailman-web (python39Packages.mailman-web)
- python38Packages.cartopy
- python38Packages.flufl_lock
- python38Packages.hyperkitty
- python38Packages.mailman-web
- python39Packages.cartopy
- python39Packages.flufl_lock
- python39Packages.hyperkitty

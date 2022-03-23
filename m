From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtpy: 2.0.0 -> 2.0.1
Date: Wed, 23 Mar 2022 06:01:06 +0000
Message-ID: <165144.c1075949757@nixpkgs.nixlore.dev>
In-Reply-To: <165144@nixpkgs.nixlore.dev>
References: <165144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165144#issuecomment-1075949757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 165144` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python310Packages.skein
- python39Packages.skein

  6 packages failed to build and already failed to build on hydra master:

- python310Packages.magicgui: log was empty
- python310Packages.napari: log was empty
- python39Packages.augmax: log was empty
- python39Packages.einops: log was empty
- python39Packages.elegy: log was empty
- python39Packages.treex: log was empty

  1 package failed to build and are new build failure:

- electrum-grs: plain log <https://termbin.com/034e>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/2454e251c9a67769a93d301b5a69a7c0/raw/index.html>

34 packages built:

- electron-cash
- electrum
- electrum-ltc
- hydrus
- ihaskell
- inkcut
- inkscape-extensions.inkcut
- napari (python39Packages.napari)
- python310Packages.ansible-kernel
- python310Packages.enaml
- python310Packages.enamlx
- python310Packages.jupyter
- python310Packages.napari-console
- python310Packages.qdarkstyle
- python310Packages.qreactor
- python310Packages.qtawesome
- python310Packages.qtconsole
- python310Packages.qtpy
- python310Packages.vega
- python39Packages.ansible-kernel
- python39Packages.enaml
- python39Packages.enamlx
- python39Packages.jupyter
- python39Packages.magicgui
- python39Packages.napari-console
- python39Packages.qdarkstyle
- python39Packages.qreactor
- python39Packages.qtawesome
- python39Packages.qtconsole
- python39Packages.qtpy
- python39Packages.stytra
- python39Packages.vega
- rare
- vorta

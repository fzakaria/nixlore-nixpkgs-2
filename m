From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] pythonPackages.*: Disable tests, nasc: Fix compilation with gcc10
Date: Mon, 11 Jan 2021 18:26:12 +0000
Message-ID: <108925.c758137324@nixpkgs.nixlore.dev>
In-Reply-To: <108925@nixpkgs.nixlore.dev>
References: <108925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108925#issuecomment-758137324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108925` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- python39Packages.cliff

  3 packages failed to build and are new build failures:

- python37Packages.optuna: log was empty
- python38Packages.optuna: log was empty
- swaglyrics: log https://termbin.com/ii7fm <https://termbin.com/ii7fm>

59 packages built:

- afew
- alot (python38Packages.alot)
- gnomecast
- lieer
- nasc
- python37Packages.alot
- python37Packages.cliff
- python37Packages.guestfs
- python37Packages.howdoi
- python37Packages.keep
- python37Packages.notmuch
- python37Packages.notmuch2
- python37Packages.pyls-black
- python37Packages.pyls-isort
- python37Packages.pyls-mypy
- python37Packages.pyls-spyder
- python37Packages.python-jsonrpc-server
- python37Packages.python-language-server
- python37Packages.scrapy-deltafetch
- python37Packages.scrapy-splash
- python37Packages.spyder
- python37Packages.swspotify
- python37Packages.three-merge
- python37Packages.worldengine
- python37Packages.xdot
- python38Packages.cliff
- python38Packages.guestfs
- python38Packages.howdoi
- python38Packages.keep
- python38Packages.notmuch
- python38Packages.notmuch2
- python38Packages.pyhaversion
- python38Packages.pyls-black
- python38Packages.pyls-isort
- python38Packages.pyls-mypy
- python38Packages.pyls-spyder
- python38Packages.python-jsonrpc-server
- python38Packages.python-language-server
- python38Packages.scrapy-deltafetch
- python38Packages.scrapy-splash
- spyder (python38Packages.spyder)
- python38Packages.swspotify
- python38Packages.three-merge
- worldengine-cli (python38Packages.worldengine)
- xdot (python38Packages.xdot)
- python39Packages.alot
- python39Packages.guestfs
- python39Packages.howdoi
- python39Packages.keep
- python39Packages.notmuch
- python39Packages.notmuch2
- python39Packages.pyhaversion
- python39Packages.python-jsonrpc-server
- python39Packages.scrapy-deltafetch
- python39Packages.scrapy-splash
- python39Packages.swspotify
- python39Packages.three-merge
- python39Packages.worldengine
- python39Packages.xdot

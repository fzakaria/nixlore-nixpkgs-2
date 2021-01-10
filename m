From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.crytic-compile: 0.1.9 -> 0.1.12
Date: Sun, 10 Jan 2021 19:08:14 +0000
Message-ID: <108851.c757527103@nixpkgs.nixlore.dev>
In-Reply-To: <108851@nixpkgs.nixlore.dev>
References: <108851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108851#issuecomment-757527103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108851` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- python37Packages.slither-analyzer: log https://termbin.com/v6rw <https://termbin.com/v6rw>
- slither-analyzer: log https://termbin.com/oihha <https://termbin.com/oihha>
- (python38Packages.slither-analyzer): log was empty
- python39Packages.slither-analyzer: log https://termbin.com/od9s <https://termbin.com/od9s>

3 packages built:

- python37Packages.crytic-compile
- python38Packages.crytic-compile
- python39Packages.crytic-compile

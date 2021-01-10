From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slither-analyzer: 0.6.14 -> 0.7.0
Date: Sun, 10 Jan 2021 23:33:23 +0000
Message-ID: <108610.c757563701@nixpkgs.nixlore.dev>
In-Reply-To: <108610@nixpkgs.nixlore.dev>
References: <108610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108610#issuecomment-757563701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108610` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- python37Packages.slither-analyzer: log https://termbin.com/yvva <https://termbin.com/yvva>
- slither-analyzer: log https://termbin.com/ltum <https://termbin.com/ltum>
- (python38Packages.slither-analyzer): log was empty
- python39Packages.slither-analyzer: log https://termbin.com/g2z4 <https://termbin.com/g2z4>

3 packages built:

- python37Packages.crytic-compile
- python38Packages.crytic-compile
- python39Packages.crytic-compile

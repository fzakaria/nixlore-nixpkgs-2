From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dnachisel: 3.2.5 -> 3.2.6
Date: Tue, 12 Jan 2021 22:30:45 +0000
Message-ID: <108943.c759078739@nixpkgs.nixlore.dev>
In-Reply-To: <108943@nixpkgs.nixlore.dev>
References: <108943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108943#issuecomment-759078739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108943` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build and are new build failures:

- python37Packages.dnachisel: log was empty
- python37Packages.primer3: log https://termbin.com/cywa <https://termbin.com/cywa>
- python38Packages.dnachisel: log was empty
- python38Packages.primer3: log https://termbin.com/74vq <https://termbin.com/74vq>
- python39Packages.dnachisel: log was empty
- python39Packages.primer3: log https://termbin.com/rak5 <https://termbin.com/rak5>

3 packages built:

- python37Packages.genome-collector
- python38Packages.genome-collector
- python39Packages.genome-collector

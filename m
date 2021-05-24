From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cssutils: 2.2.0 -> 2.3.0
Date: Mon, 24 May 2021 09:35:11 +0000
Message-ID: <124235.c846916912@nixpkgs.nixlore.dev>
In-Reply-To: <124235@nixpkgs.nixlore.dev>
References: <124235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124235#issuecomment-846916912
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124235` at ade1f796 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.Nikola <https://gist.github.com/f6504886c784eb403247f04cfeb5c325>
- python39Packages.Nikola <https://gist.github.com/b26969a00044857276c7e11ed0349c52>

  15 packages built successfully:

- gnomecast
- python38Packages.cssutils
- python38Packages.premailer
- python38Packages.pycaption
- python38Packages.pygal
- python38Packages.tinycss
- python38Packages.weasyprint
- xml2rfc (python38Packages.xml2rfc)
- python39Packages.cssutils
- python39Packages.premailer
- python39Packages.pycaption
- python39Packages.pygal
- python39Packages.tinycss
- python39Packages.weasyprint
- sourcehut.metasrht

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124235` at ade1f796 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.Nikola <https://gist.github.com/6726371b40068c24f27de8c5016c48de>
- python39Packages.Nikola <https://gist.github.com/e34700affc1ef6cd5d4e540c9b88e7ef>

  15 packages built successfully:

- gnomecast
- python38Packages.cssutils
- python38Packages.premailer
- python38Packages.pycaption
- python38Packages.pygal
- python38Packages.tinycss
- python38Packages.weasyprint
- xml2rfc (python38Packages.xml2rfc)
- python39Packages.cssutils
- python39Packages.premailer
- python39Packages.pycaption
- python39Packages.pygal
- python39Packages.tinycss
- python39Packages.weasyprint
- sourcehut.metasrht

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

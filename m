From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.osmnx: 0.9 -> 1.1.1
Date: Wed, 30 Jun 2021 18:48:49 +0000
Message-ID: <128800.c871645735@nixpkgs.nixlore.dev>
In-Reply-To: <128800@nixpkgs.nixlore.dev>
References: <128800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128800#issuecomment-871645735
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128800` at 017b4f11 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.osmnx <https://gist.github.com/86dfc1d4b9059ed1a93ab4d573f4c373>
- python39Packages.osmnx <https://gist.github.com/de4c56a71bf8759348e3bb742843f68c>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128800` at 017b4f11 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.osmnx
- python39Packages.osmnx

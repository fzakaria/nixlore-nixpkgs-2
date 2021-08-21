From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pydmd: init at 0.3.3
Date: Sat, 21 Aug 2021 12:55:00 +0000
Message-ID: <135055.c903112598@nixpkgs.nixlore.dev>
In-Reply-To: <135055@nixpkgs.nixlore.dev>
References: <135055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135055#issuecomment-903112598
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135055` at 3dbd616b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pydmd <https://gist.github.com/e75399a9ffdc8b853628c0fd741cf0ab>
- python39Packages.pydmd <https://gist.github.com/b33a91d7d24374f00e38590bd3b40cad>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135055` at 02753974 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pydmd
- python39Packages.pydmd

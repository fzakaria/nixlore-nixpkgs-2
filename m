From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: 2.2.4 -> 2.2.9
Date: Sun, 22 Aug 2021 13:51:12 +0000
Message-ID: <135208.c903272237@nixpkgs.nixlore.dev>
In-Reply-To: <135208@nixpkgs.nixlore.dev>
References: <135208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135208#issuecomment-903272237
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135208` at 67dd93e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.tiledb <https://gist.github.com/fc2e39c69303bc4ecc540234a9da5e02>
- python39Packages.tiledb <https://gist.github.com/23b97398e3365d1a4825968e0b2e56fa>

  2 packages skipped due to time constraints:

- cloudcompare
- pdal

  1 package built successfully:

- tiledb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135208` at 67dd93e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.tiledb <https://gist.github.com/04d86c2cde77a953ae3a22c092a5bad0>
- python39Packages.tiledb <https://gist.github.com/7ff9cc059956d51ff157fc60a81ee2e7>

  3 packages built successfully:

- cloudcompare
- pdal
- tiledb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

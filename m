From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.geopandas:_0.8.1_=E2=86=92_0.9.?= =?utf-8?q?0?=
Date: Wed, 19 May 2021 07:32:50 +0000
Message-ID: <123637.c843829532@nixpkgs.nixlore.dev>
In-Reply-To: <123637@nixpkgs.nixlore.dev>
References: <123637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123637#issuecomment-843829532
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123637` at c310a753 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.osmnx
- python39Packages.osmnx

  2 packages failed to build:

- python38Packages.geopandas <https://gist.github.com/7caf12b320b5b9de0c384876f7709624>
- python39Packages.geopandas <https://gist.github.com/c3a03a8850291282948d003700a2b8f8>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123637` at c310a753 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.osmnx
- python39Packages.osmnx

  3 packages built successfully:

- python38Packages.geopandas
- python39Packages.geopandas
- tests.trivial

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-cache: 0.7.2 -> 0.7.3
Date: Wed, 11 Aug 2021 12:08:55 +0000
Message-ID: <133480.c896771300@nixpkgs.nixlore.dev>
In-Reply-To: <133480@nixpkgs.nixlore.dev>
References: <133480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133480#issuecomment-896771300
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133480` at b092084e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.tvdb_api <https://gist.github.com/66b88732ad48c2b70b8998c7617c4229>
- python39Packages.tvdb_api <https://gist.github.com/923be73a2d6adb188e8c148e1e7b3cc1>

  6 packages built successfully:

- cryptop
- mnamer
- python38Packages.pysychonaut
- python38Packages.requests-cache
- python39Packages.pysychonaut
- python39Packages.requests-cache

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133480` at b092084e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.tvdb_api <https://gist.github.com/b7d6812df89d7ae0a7d86bf02bd02ada>
- python39Packages.tvdb_api <https://gist.github.com/4e482bd62502080c1aa42481536b14b2>

  6 packages built successfully:

- cryptop
- mnamer
- python38Packages.pysychonaut
- python38Packages.requests-cache
- python39Packages.pysychonaut
- python39Packages.requests-cache

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-cache: 0.7.0 -> 0.7.1
Date: Wed, 14 Jul 2021 11:01:22 +0000
Message-ID: <130161.c879797466@nixpkgs.nixlore.dev>
In-Reply-To: <130161@nixpkgs.nixlore.dev>
References: <130161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130161#issuecomment-879797466
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130161` at 14c93bdd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.tvdb_api <https://gist.github.com/5e68df321eb563488a679f4809d49608>
- python39Packages.tvdb_api <https://gist.github.com/cf81dbd5e2cfc7e179cbb7677731fd96>

  5 packages built successfully:

- cryptop
- python38Packages.pysychonaut
- python38Packages.requests-cache
- python39Packages.pysychonaut
- python39Packages.requests-cache

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130161` at 14c93bdd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.tvdb_api <https://gist.github.com/a31979bac920743f7edce954242ce696>
- python39Packages.tvdb_api <https://gist.github.com/6df10f73c230c0750483cc425eaeb3b6>

  5 packages built successfully:

- cryptop
- python38Packages.pysychonaut
- python38Packages.requests-cache
- python39Packages.pysychonaut
- python39Packages.requests-cache

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

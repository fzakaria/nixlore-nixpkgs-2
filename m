From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.databases: 0.2.6 -> 0.4.3
Date: Sat, 08 May 2021 02:32:04 +0000
Message-ID: <122137.c834982225@nixpkgs.nixlore.dev>
In-Reply-To: <122137@nixpkgs.nixlore.dev>
References: <122137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122137#issuecomment-834982225
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122137` at c38af23f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.fastapi <https://gist.github.com/e1bfad21096c63221fad7fedacff68e8>
- python39Packages.fastapi <https://gist.github.com/b2d7629818168b9fab44f3d6fa9ce3c4>

  8 packages built successfully:

- python38Packages.databases
- python38Packages.orm
- python38Packages.slack-sdk
- python38Packages.starlette
- python39Packages.databases
- python39Packages.orm
- python39Packages.slack-sdk
- python39Packages.starlette

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122137` at c38af23f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.fastapi <https://gist.github.com/50b5f567112596fb08bdd2c96900d6a2>
- python39Packages.fastapi <https://gist.github.com/c9522d7f23fe94e68f22f6c5f0afc126>

  8 packages built successfully:

- python38Packages.databases
- python38Packages.orm
- python38Packages.slack-sdk
- python38Packages.starlette
- python39Packages.databases
- python39Packages.orm
- python39Packages.slack-sdk
- python39Packages.starlette

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

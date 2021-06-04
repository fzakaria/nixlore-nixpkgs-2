From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mautrix: 0.8.17 -> 0.9.3
Date: Fri, 04 Jun 2021 22:47:24 +0000
Message-ID: <125742.c855070986@nixpkgs.nixlore.dev>
In-Reply-To: <125742@nixpkgs.nixlore.dev>
References: <125742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125742#issuecomment-855070986
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125742` at cc7d7627 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mautrix-signal <https://gist.github.com/dbc281641f1305bb5bb53665c192572c>
- mautrix-telegram <https://gist.github.com/d976a2c0217e4580c9bc9b8c145ce18c>

  2 packages built successfully:

- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python39Packages.mautrix (python39Packages.mautrix-appservice)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125742` at cc7d7627 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mautrix-signal <https://gist.github.com/1b34f23d1f62ddbb7c93fc91f9425647>
- mautrix-telegram <https://gist.github.com/f54721e8ef69841bb093f0c848cd794d>

  2 packages built successfully:

- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python39Packages.mautrix (python39Packages.mautrix-appservice)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

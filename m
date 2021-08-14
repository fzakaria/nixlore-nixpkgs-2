From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.jupyterlab_server: 2.6.0 -> 2.7.0
Date: Sat, 14 Aug 2021 16:58:11 +0000
Message-ID: <133862.c898930049@nixpkgs.nixlore.dev>
In-Reply-To: <133862@nixpkgs.nixlore.dev>
References: <133862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133862#issuecomment-898930049
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133862` at 68e98baa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.jupyterlab <https://gist.github.com/66a595d5cddce54d045fef7dc6e1dea8>
- python38Packages.jupyterlab_server <https://gist.github.com/52443d37ede7a8c985589a19fd1190e9>
- python38Packages.jupytext <https://gist.github.com/20b33c3d72705df624091a25b8b146a8>
- python39Packages.jupyterlab <https://gist.github.com/e16bc8c05647a62466b69c00b0d2b414>
- python39Packages.jupyterlab_server <https://gist.github.com/4e02fc978dfd9fba9bd697c657703e88>
- python39Packages.jupytext <https://gist.github.com/4b0444d50c1b0f8a350e31d264b7b34e>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133862` at 68e98baa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.jupyterlab <https://gist.github.com/346194f533d2f257c69e13042b10c7ff>
- python38Packages.jupyterlab_server <https://gist.github.com/eb2b8bbf7e08a9095a2cbb6cf8302ab3>
- python38Packages.jupytext <https://gist.github.com/622ba60a9c6875c3912b9ae519a27c7f>
- python39Packages.jupyterlab <https://gist.github.com/e1907d8f45c8428a3378d6429ee4d6e2>
- python39Packages.jupyterlab_server <https://gist.github.com/67b1c54dbc78b95a623e3931eaae5094>
- python39Packages.jupytext <https://gist.github.com/1540ec086316b4aa550b486377a19756>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

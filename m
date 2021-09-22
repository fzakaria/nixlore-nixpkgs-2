From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.cli-helpers: 2.1.0 -> 2.2.0
Date: Wed, 22 Sep 2021 03:03:53 +0000
Message-ID: <138865.c924542708@nixpkgs.nixlore.dev>
In-Reply-To: <138865@nixpkgs.nixlore.dev>
References: <138865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138865#issuecomment-924542708
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138865` at e966f95d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pgcli <https://gist.github.com/93ff58c4aeee2b5c0f9135f0b3329797> (python39Packages.pgcli)
- python38Packages.pgcli <https://gist.github.com/98def4c81bdb229a6a17ae6713a55f63>

  4 packages built successfully:

- litecli
- mycli
- python38Packages.cli-helpers
- python39Packages.cli-helpers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138865` at e966f95d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pgcli <https://gist.github.com/2700afdcff14bb813bfd805218e651f2> (python39Packages.pgcli)
- python38Packages.pgcli <https://gist.github.com/8ad4534dd0a7d27bc09008f8650525e9>

  4 packages built successfully:

- litecli
- mycli
- python38Packages.cli-helpers
- python39Packages.cli-helpers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

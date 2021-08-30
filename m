From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.cli-helpers: 2.1.0 -> 2.2.0
Date: Mon, 30 Aug 2021 09:51:20 +0000
Message-ID: <136148.c908204848@nixpkgs.nixlore.dev>
In-Reply-To: <136148@nixpkgs.nixlore.dev>
References: <136148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136148#issuecomment-908204848
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136148` at fdb3b756 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pgcli <https://gist.github.com/69b3c243c6fb825b2856d4cf7ba12bd8> (python39Packages.pgcli)
- python38Packages.pgcli <https://gist.github.com/cb5297fdd781ca372d20ad9b4549fb7b>

  4 packages built successfully:

- litecli
- mycli
- python38Packages.cli-helpers
- python39Packages.cli-helpers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136148` at fdb3b756 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pgcli <https://gist.github.com/d26661b7aa7b28d967f6fde40f4a124d> (python39Packages.pgcli)
- python38Packages.pgcli <https://gist.github.com/740f33cb0fe8c4ddf2ca63d8eb6ef3e0>

  4 packages built successfully:

- litecli
- mycli
- python38Packages.cli-helpers
- python39Packages.cli-helpers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

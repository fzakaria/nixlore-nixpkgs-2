From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.synergy: init at 0.5.1
Date: Fri, 23 Jul 2021 03:46:30 +0000
Message-ID: <131131.c885378676@nixpkgs.nixlore.dev>
In-Reply-To: <131131@nixpkgs.nixlore.dev>
References: <131131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131131#issuecomment-885378676
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131131` at 4ebfdf3b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.synergy <https://gist.github.com/cb44a41fb483f9b7d7a52e47ea30150e>
- python39Packages.synergy <https://gist.github.com/d3c2a184602f240630802e5c919957ff>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131131` at 4ebfdf3b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.synergy
- python39Packages.synergy

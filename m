From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.policy-sentry: 0.11.16 -> 0.11.17
Date: Sat, 25 Sep 2021 20:41:44 +0000
Message-ID: <139475.c927180255@nixpkgs.nixlore.dev>
In-Reply-To: <139475@nixpkgs.nixlore.dev>
References: <139475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139475#issuecomment-927180255
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139475` at 0a013b15 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.cloudsplaining <https://gist.github.com/efb5b4a462ba00607ca4503b593773db>
- python39Packages.cloudsplaining <https://gist.github.com/e004d5a0ee1ec6459480e1b66ece7b5e>

  2 packages built successfully:

- python38Packages.policy-sentry
- python39Packages.policy-sentry

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139475` at 0a013b15 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.cloudsplaining <https://gist.github.com/245b129c4cdd2f271a4078b460f8a1af>
- python39Packages.cloudsplaining <https://gist.github.com/c76276035f9333ba71b8cd663c4359ba>

  2 packages built successfully:

- python38Packages.policy-sentry
- python39Packages.policy-sentry

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

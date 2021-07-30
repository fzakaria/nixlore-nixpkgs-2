From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 4.0.3 -> 4.0.5
Date: Fri, 30 Jul 2021 23:18:29 +0000
Message-ID: <132177.c890249158@nixpkgs.nixlore.dev>
In-Reply-To: <132177@nixpkgs.nixlore.dev>
References: <132177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132177#issuecomment-890249158
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132177` at f730b8ed run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- gen-oath-safe <https://gist.github.com/9b9d8116bfb6d67d97e5c577c022e308>
- yubikey-manager <https://gist.github.com/5286d0610174307a03464555cbb5f840>
- yubikey-manager-qt <https://gist.github.com/349bc6d12400f56d513e69f3c35e69fe>
- yubioath-desktop <https://gist.github.com/1b21763dca126736a3b640323c818ef6>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132177` at f730b8ed run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gen-oath-safe <https://gist.github.com/9d8f43dc15a38309e41bf56703c4038a>
- yubikey-manager <https://gist.github.com/9f258980c6b792c82cc805deaa6897f6>
- yubikey-manager-qt <https://gist.github.com/171e74ed3fddcce17869aa0d5903e554>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

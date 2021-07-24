From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.{macaddr, ipaddr*}: 5.0.1 -> 5.1.0
Date: Sat, 24 Jul 2021 21:55:25 +0000
Message-ID: <131343.c886115757@nixpkgs.nixlore.dev>
In-Reply-To: <131343@nixpkgs.nixlore.dev>
References: <131343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131343#issuecomment-886115757
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131343` at 29a1c143 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jackline <https://gist.github.com/f96cbb5563c6f5ababc1bc2ef2693739>

  2 packages built successfully:

- comby
- dune-release

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131343` at 29a1c143 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- comby
- dune-release
- jackline

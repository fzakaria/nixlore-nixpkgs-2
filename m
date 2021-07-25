From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.x509: 0.13.0 -> 0.14.0
Date: Sun, 25 Jul 2021 14:21:25 +0000
Message-ID: <131342.c886209316@nixpkgs.nixlore.dev>
In-Reply-To: <131342@nixpkgs.nixlore.dev>
References: <131342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131342#issuecomment-886209316
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131342` at fa9165e6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- comby
- dune-release
- jackline

--------

Result of `nixpkgs-review pr 131342` at fa9165e6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jackline <https://gist.github.com/d9e5fed2d03c6d1bfba218be3a6c9b15>

  2 packages built successfully:

- comby
- dune-release

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

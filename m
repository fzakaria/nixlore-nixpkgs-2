From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.tyxml:_4.4.0_=E2=86=92_4.5.0?=
Date: Wed, 26 May 2021 06:48:47 +0000
Message-ID: <124457.c848512942@nixpkgs.nixlore.dev>
In-Reply-To: <124457@nixpkgs.nixlore.dev>
References: <124457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124457#issuecomment-848512942
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124457` at 3fcd7a46 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- ocamlformat_0_11_0 <https://gist.github.com/3bbe56e89e22929265afe2ce044019f8>
- ocamlformat_0_12 <https://gist.github.com/facda27c9908d9a7cd083724d89633e3>
- ocamlformat_0_13_0 <https://gist.github.com/2acbe9b172074fd8a4c13a9e55573bef>
- ocamlformat_0_14_0 <https://gist.github.com/e1d3896e7ab45cd3e2d7a8bd2274a94c>
- ocamlformat_0_14_1 <https://gist.github.com/63988d9363bcb7ed6520d01b9252a313>
- ocamlformat_0_14_2 <https://gist.github.com/5d5a26fb2b1cd9144e5af13e357517ee>

  7 packages built successfully:

- dune-release
- ocamlformat
- ocamlformat_0_14_3
- ocamlformat_0_15_0
- ocamlformat_0_15_1
- ocamlformat_0_16_0
- ocamlformat_0_17_0

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124457` at 3fcd7a46 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built successfully:

- dune-release
- ocamlformat
- ocamlformat_0_11_0
- ocamlformat_0_12
- ocamlformat_0_13_0
- ocamlformat_0_14_0
- ocamlformat_0_14_1
- ocamlformat_0_14_2
- ocamlformat_0_14_3
- ocamlformat_0_15_0
- ocamlformat_0_15_1
- ocamlformat_0_16_0
- ocamlformat_0_17_0

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-21.05]_ocamlPackages.tyxml:_4?= =?utf-8?q?.4.0_=E2=86=92_4.5.0?=
Date: Sun, 30 May 2021 15:27:08 +0000
Message-ID: <124970.c851017151@nixpkgs.nixlore.dev>
In-Reply-To: <124970@nixpkgs.nixlore.dev>
References: <124970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124970#issuecomment-851017151
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124970` at e3a1e350 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- ocamlformat_0_11_0 <https://gist.github.com/21cb5c9dbf7f62d6d3e1b0f4586561d8>
- ocamlformat_0_12 <https://gist.github.com/89877057da764ccbbbd29f6eab4f829c>
- ocamlformat_0_13_0 <https://gist.github.com/f3c650853dfe63edc7f483a98c4d4acd>
- ocamlformat_0_14_0 <https://gist.github.com/bb39520623b3d49ff0d0e9c37ff17f4e>
- ocamlformat_0_14_1 <https://gist.github.com/f05dca1df18cbc8376dec147695878cc>
- ocamlformat_0_14_2 <https://gist.github.com/67795a1e1ed98500a7f9717ce56e8ed9>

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

Result of `nixpkgs-review pr 124970` at e3a1e350 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

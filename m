From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-21.05]_ocamlPackages.lwt:_5.4?= =?utf-8?q?.0_=E2=86=92_5.4.1?=
Date: Wed, 09 Jun 2021 08:09:51 +0000
Message-ID: <126321.c857484468@nixpkgs.nixlore.dev>
In-Reply-To: <126321@nixpkgs.nixlore.dev>
References: <126321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126321#issuecomment-857484468
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126321` at c87db00b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- jackline <https://gist.github.com/3fde210538a354f5d11eee9bcc6474bf>
- stog <https://gist.github.com/f682fcd97e906b4575da5d07b464b471>

  8 packages built successfully:

- acgtk
- dune-release
- flow
- google-drive-ocamlfuse
- libbap
- python38Packages.bap
- python39Packages.bap
- reason

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126321` at c87db00b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- acgtk
- dune-release
- flow
- google-drive-ocamlfuse
- jackline
- libbap
- python38Packages.bap
- python39Packages.bap
- reason
- stog

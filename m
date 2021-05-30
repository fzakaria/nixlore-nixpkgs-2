From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-21.05]_ocamlPackages.uri:_4.0?= =?utf-8?q?.0_=E2=86=92_4.2.0?=
Date: Sun, 30 May 2021 14:53:22 +0000
Message-ID: <124962.c851012572@nixpkgs.nixlore.dev>
In-Reply-To: <124962@nixpkgs.nixlore.dev>
References: <124962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124962#issuecomment-851012572
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124962` at 69220c99 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- dune-release
- libbap
- python38Packages.bap
- python39Packages.bap
- stog

--------

Result of `nixpkgs-review pr 124962` at 69220c99 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- stog <https://gist.github.com/65d2e426d38afaf41c2ffe6cb7d5ba9e>

  4 packages built successfully:

- dune-release
- libbap
- python38Packages.bap
- python39Packages.bap

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

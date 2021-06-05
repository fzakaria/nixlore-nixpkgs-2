From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocplib-endian: 1.0 -> 1.1
Date: Sat, 05 Jun 2021 17:11:36 +0000
Message-ID: <125815.c855268253@nixpkgs.nixlore.dev>
In-Reply-To: <125815@nixpkgs.nixlore.dev>
References: <125815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125815#issuecomment-855268253
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125815` at e27441ea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

--------

Result of `nixpkgs-review pr 125815` at e27441ea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- jackline <https://gist.github.com/be834f7c2906ac6fbf3a5d52d5137927>
- stog <https://gist.github.com/d0fd65024a4d9e5f9138682a9a0c6027>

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

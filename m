From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sedlex_2: 2.2 -> 2.3
Date: Fri, 16 Apr 2021 15:14:08 +0000
Message-ID: <119622.c821247506@nixpkgs.nixlore.dev>
In-Reply-To: <119622@nixpkgs.nixlore.dev>
References: <119622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119622#issuecomment-821247506
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119622` at 3fd28f67 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- beluga <https://gist.github.com/d2f8b23a37d48ab64072397b95414595>

  10 packages built successfully:

- flow
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- libbap
- liquidsoap
- python38Packages.bap
- python39Packages.bap

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119622` at 3fd28f67 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- beluga <https://gist.github.com/77e2ba7c61b02c8735d556c4f345df6d>

  10 packages built successfully:

- flow
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- libbap
- liquidsoap
- python38Packages.bap
- python39Packages.bap

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opam-file-format: 2.1.2 -> 2.1.3
Date: Sun, 06 Jun 2021 01:20:50 +0000
Message-ID: <125874.c855320062@nixpkgs.nixlore.dev>
In-Reply-To: <125874@nixpkgs.nixlore.dev>
References: <125874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125874#issuecomment-855320062
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125874` at 61a61b68 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  45 packages built successfully:

- acgtk
- alt-ergo
- beluga
- coqPackages.coq-elpi
- coqPackages.hierarchy-builder
- coqPackages.mathcomp-analysis
- csvtool
- dune-release
- eff
- flow
- framac
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- jackline
- libbap
- liquidsoap
- ocaml-crunch
- ocaml-top
- ocamlformat (ocamlformat_0_18_0)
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
- opaline
- opam-installer
- ott
- patdiff
- python38Packages.bap
- python39Packages.bap
- reason
- satysfi
- stog
- why3

--------

Result of `nixpkgs-review pr 125874` at 61a61b68 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- jackline <https://gist.github.com/b31664805abb4bba126365250202fede>
- ocamlformat_0_11_0 <https://gist.github.com/8b05f092ba9d65fda6bb330e95bef8c7>
- ocamlformat_0_12 <https://gist.github.com/e6dc0f174f848feef02d9ec2f7c5873d>
- ocamlformat_0_13_0 <https://gist.github.com/aed86e90f41a7b1607b727ad84b646c9>
- ocamlformat_0_14_0 <https://gist.github.com/f3d0ce80c0ad3045714442f5749a92d7>
- ocamlformat_0_14_1 <https://gist.github.com/e9a8ad677503117988ff7d44de00d635>
- ocamlformat_0_14_2 <https://gist.github.com/2e4f5a234a022dbc2e83cf19d6670462>
- stog <https://gist.github.com/f351b4dcade0d31f38b14f0cde140516>

  37 packages built successfully:

- acgtk
- alt-ergo
- beluga
- coqPackages.coq-elpi
- coqPackages.hierarchy-builder
- coqPackages.mathcomp-analysis
- csvtool
- dune-release
- eff
- flow
- framac
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- libbap
- liquidsoap
- ocaml-crunch
- ocaml-top
- ocamlformat (ocamlformat_0_18_0)
- ocamlformat_0_14_3
- ocamlformat_0_15_0
- ocamlformat_0_15_1
- ocamlformat_0_16_0
- ocamlformat_0_17_0
- opaline
- opam-installer
- ott
- patdiff
- python38Packages.bap
- python39Packages.bap
- reason
- satysfi
- why3

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_2: 2.8.4 -> 2.8.5
Date: Mon, 29 Mar 2021 15:12:44 +0000
Message-ID: <117940.c809462575@nixpkgs.nixlore.dev>
In-Reply-To: <117940@nixpkgs.nixlore.dev>
References: <117940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117940#issuecomment-809462575
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117940` at cf6f4165 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages skipped due to time constraints:

- dune-release
- flow
- jackline
- libbap
- orpie
- ott
- python38Packages.bap
- python38Packages.guestfs
- python39Packages.bap
- python39Packages.guestfs
- ...

  40 packages built successfully:

- acgtk
- alt-ergo
- beluga
- dot-merlin-reader
- dune_2
- eff
- framac
- fstar
- google-drive-ocamlfuse
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- libguestfs
- liquidsoap
- obelisk
- ocaml-crunch
- ocaml-top
- ocamlformat (ocamlformat_0_17_0)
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
- ocsigen-i18n
- opa
- opaline
- opam-installer
- patdiff
- reason
- satysfi
- stog
- virt-top
- why3

--------

Result of `nixpkgs-review pr 117940` at cf6f4165 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- opa

  7 packages failed to build:

- ocamlformat_0_11_0 <https://gist.github.com/7c44d0a82489921b9e04f365c206f08f>
- ocamlformat_0_12 <https://gist.github.com/71562ca5f1a0a361b98a8481cf762cb5>
- ocamlformat_0_13_0 <https://gist.github.com/64975a5c1613a3671b0bad03c2074404>
- ocamlformat_0_14_0 <https://gist.github.com/a95833aa2f0e3184e59547ca1de680ca>
- ocamlformat_0_14_1 <https://gist.github.com/74667daac093a85f0bf8f9637204d022>
- ocamlformat_0_14_2 <https://gist.github.com/2b4a00f071c4a661f0f212268305f424>
- stog <https://gist.github.com/6c779a679cc71006a16d933b1f62a68e>

  12 packages skipped due to time constraints:

- flow
- framac
- jackline
- libbap
- orpie
- ott
- python38Packages.bap
- python38Packages.guestfs
- python39Packages.bap
- python39Packages.guestfs
- ...

  30 packages built successfully:

- acgtk
- alt-ergo
- beluga
- dot-merlin-reader
- dune-release
- dune_2
- eff
- fstar
- google-drive-ocamlfuse
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- libguestfs
- liquidsoap
- obelisk
- ocaml-crunch
- ocaml-top
- ocamlformat (ocamlformat_0_17_0)
- ocamlformat_0_14_3
- ocamlformat_0_15_0
- ocamlformat_0_15_1
- ocamlformat_0_16_0
- opaline
- opam-installer
- patdiff
- reason
- satysfi
- virt-top

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

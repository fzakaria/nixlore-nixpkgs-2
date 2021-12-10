From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/development: switch to fetchFromGitHub part 4
Date: Fri, 10 Dec 2021 02:30:50 +0000
Message-ID: <143900.c990548671@nixpkgs.nixlore.dev>
In-Reply-To: <143900@nixpkgs.nixlore.dev>
References: <143900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143900#issuecomment-990548671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 143900` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and already failed to build on hydra master:

- fstar: log was empty
- ligo: log was empty
- ocamlformat_0_15_0: log was empty

  1 package failed to build and are new build failure:

- opa: log was empty

39 packages built:

- acgtk
- comby
- coqPackages.serapi
- dot-merlin-reader
- dune-release
- eff
- framac
- google-drive-ocamlfuse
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
- ocamlformat_0_11_0
- ocamlformat_0_12
- ocamlformat_0_13_0
- ocamlformat_0_14_0
- ocamlformat_0_14_1
- ocamlformat_0_14_2
- ocamlformat_0_14_3
- ocamlformat_0_15_1
- ocamlformat_0_16_0
- ocamlformat_0_17_0
- ocamlformat_0_18_0
- python38Packages.bap
- python39Packages.bap
- satysfi
- sawjap
- sks
- soupault
- stog
- wayland-proxy-virtwl
- why3

---

manually build opa

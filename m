From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dune_3: 3.6.2 -> 3.7.0
Date: Sun, 26 Feb 2023 12:32:04 +0000
Message-ID: <216897.c1445349774@nixpkgs.nixlore.dev>
In-Reply-To: <216897@nixpkgs.nixlore.dev>
References: <216897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216897#issuecomment-1445349774
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 216897` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- liquidsoap (requires following Python dependencies: cryptography (required: ('>=3.3.2', '<38.0.5')) (version installed: 39.0.1)

  64 packages built:

- acgtk
- anders
- beluga
- coccinelle
- comby
- coqPackages.addition-chains
- coqPackages.coqeal
- coqPackages.coqide
- coqPackages.gaia-hydras
- coqPackages.goedel
- coqPackages.hydra-battles
- coqPackages.mathcomp-word
- coqPackages.multinomials
- coqPackages.serapi
- coqPackages.topology
- coqPackages.zorns-lemma
- cvehound
- dune-release
- dune_3
- easycrypt
- eff
- flitter
- flow
- framac
- fstar
- google-drive-ocamlfuse
- haxe (haxe_4_2)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- jackline
- libbap
- ligo
- obelisk
- ocamlformat (ocamlformat_0_24_1)
- ocamlformat_0_19_0
- ocamlformat_0_20_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocsigen-i18n
- opam-installer
- opam2json
- orpie
- python310Packages.bap
- python311Packages.bap
- reason
- sail-riscv-rv32
- sail-riscv-rv64
- satysfi
- sks
- soupault
- stog
- vscode-extensions.chenglou92.rescript-vscode
- wayland-proxy-virtwl
- why3

* fiber still errors.

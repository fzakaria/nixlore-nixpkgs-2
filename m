From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: default to version 3 of Dune
Date: Fri, 12 May 2023 07:18:20 +0000
Message-ID: <231405.c1545290710@nixpkgs.nixlore.dev>
In-Reply-To: <231405@nixpkgs.nixlore.dev>
References: <231405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231405#issuecomment-1545290710
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good through nixpkgs-review: 

```
107 packages built:
acgtk advi alt-ergo anders beluga cmdstan coccinelle comby compcert compcert.doc compcert.lib compcert.man coqPackages.coq-elpi coqPackages.coq-lsp coqPackages.coqide coqPackages.hierarchy-builder coqPackages.mathcomp-algebra-tactics coqPackages.mathcomp-analysis coqPackages.mathcomp-classical coqPackages.serapi coqPackages.trakt coq_8_10 coq_8_11 coq_8_12 coq_8_13 coq_8_7 coq_8_8 coq_8_9 csvtool cvehound cvehound.dist diffoscope diffoscope.dist diffoscope.man dot-merlin-reader dune-release easycrypt eff flitter flow framac fstar glsurf google-drive-ocamlfuse guestfs-tools haxe haxePackages.format haxePackages.heaps haxePackages.hlopenal haxePackages.hlsdl hxcpp haxePackages.hxcs haxePackages.hxjava haxePackages.hxnodejs_4 haxe_4_0 haxe_4_1 heptagon ikos jackline jasmin-compiler libbap libguestfs ligo liquidsoap monotoneViz obelisk ocaml-crunch ocaml-top ocamlformat ocamlformat_0_19_0 ocamlformat_0_20_0 ocamlformat_0_20_1 ocamlformat_0_21_0 ocamlformat_0_22_4 ocamlformat_0_23_0 opaline opam-installer opam2json orpie ott patdiff prooftree python310Packages.bap python310Packages.bap.dist python310Packages.guestfs python310Packages.guestfs.dist python311Packages.bap python311Packages.bap.dist python311Packages.guestfs python311Packages.guestfs.dist reason sail-riscv-rv32 sail-riscv-rv64 satysfi sawjap sks sks.webSamples soupault spark2014 stanc stog unison usync vagrant virt-top wayland-proxy-virtwl why3
```

But, is it considered a breaking change?

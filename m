From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_deriving: 4.5 -> 5.1 and related changes
Date: Fri, 01 Jan 2021 16:45:19 +0000
Message-ID: <108137.c753342528@nixpkgs.nixlore.dev>
In-Reply-To: <108137@nixpkgs.nixlore.dev>
References: <108137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108137#issuecomment-753342528
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know why `nixpkgs-review` thinks `arp`, `mirage-nat`, `mirage-vnetif` and `tcpip` are broken.

Result of `nixpkgs-review pr 108137` [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- ocamlPackages.arp
- ocamlPackages.mirage-nat
- ocamlPackages.mirage-vnetif
- ocamlPackages.tcpip

  69 packages built:

- beluga
- coqPackages.coq-elpi
- coqPackages.hierarchy-builder
- dune-release
- flow
- fstar
- jackline
- libbap
- liquidsoap
- ocamlPackages.bisect_ppx
- ocamlPackages.bitstring
- ocamlPackages.cohttp-lwt-unix
- ocamlPackages.conduit-lwt-unix
- ocamlPackages.curly
- ocamlPackages.dns-certify
- ocamlPackages.dns-cli
- ocamlPackages.eliom
- ocamlPackages.elpi
- ocamlPackages.ethernet
- ocamlPackages.fiat-p256
- ocamlPackages.git
- ocamlPackages.git-http
- ocamlPackages.git-unix
- ocamlPackages.graphql-cohttp
- ocamlPackages.graphql_ppx
- ocamlPackages.hacl_x25519
- ocamlPackages.iri
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-http
- ocamlPackages.irmin-unix
- ocamlPackages.jingoo
- ocamlPackages.jwto
- ocamlPackages.lwt_ppx
- ocamlPackages.mirage-logs
- ocamlPackages.mirage-profile
- ocamlPackages.nocrypto
- ocamlPackages.ocaml-monadic
- ocamlPackages.ocsigen-start
- ocamlPackages.ocsigen-toolkit
- ocamlPackages.ocsigen_server
- ocamlPackages.opium
- ocamlPackages.pcap-format
- ocamlPackages.pgocaml
- ocamlPackages.pgocaml_ppx
- ocamlPackages.phylogenetics
- ocamlPackages.piqi
- ocamlPackages.piqi-ocaml
- ocamlPackages.ppx_blob
- ocamlPackages.ppx_cstruct
- ocamlPackages.ppx_deriving
- ocamlPackages.ppx_deriving-4-5
- ocamlPackages.ppx_deriving_rpc
- ocamlPackages.ppx_deriving_yojson
- ocamlPackages.ppx_import
- ocamlPackages.ppx_tools_versioned
- ocamlPackages.prof_spacetime
- ocamlPackages.reason
- ocamlPackages.rpclib-lwt
- ocamlPackages.sedlex
- ocamlPackages.sedlex_2
- ocamlPackages.tls
- ocamlPackages.visitors
- ocamlPackages.xtmpl
- python37Packages.bap
- python38Packages.bap
- python39Packages.bap
- satysfi
- stog

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_deriving: 4.5 -> 5.1 and related changes
Date: Sat, 09 Jan 2021 19:58:39 +0000
Message-ID: <108137.c757359122@nixpkgs.nixlore.dev>
In-Reply-To: <108137@nixpkgs.nixlore.dev>
References: <108137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108137#issuecomment-757359122
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure due to #96090

Result of `nixpkgs-review pr 108137` [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ocamlPackages.ppx_deriving_protobuf

  1 package failed to build:

- ocamlPackages.irmin-unix

  42 packages built:

- coqPackages.coq-elpi
- coqPackages.hierarchy-builder
- dune-release
- flow
- fstar
- jackline
- ocamlPackages.cohttp-lwt-unix
- ocamlPackages.conduit-lwt-unix
- ocamlPackages.curly
- ocamlPackages.dns-certify
- ocamlPackages.dns-cli
- ocamlPackages.eliom
- ocamlPackages.elpi
- ocamlPackages.fiat-p256
- ocamlPackages.git
- ocamlPackages.git-http
- ocamlPackages.git-unix
- ocamlPackages.graphql-cohttp
- ocamlPackages.hacl_x25519
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-http
- ocamlPackages.jingoo
- ocamlPackages.jwto
- ocamlPackages.mirage-nat
- ocamlPackages.nocrypto
- ocamlPackages.ocsigen-start
- ocamlPackages.ocsigen-toolkit
- ocamlPackages.ocsigen_server
- ocamlPackages.opium
- ocamlPackages.pgocaml
- ocamlPackages.pgocaml_ppx
- ocamlPackages.phylogenetics
- ocamlPackages.ppx_deriving
- ocamlPackages.ppx_deriving_rpc
- ocamlPackages.ppx_deriving_yojson
- ocamlPackages.ppx_import
- ocamlPackages.prof_spacetime
- ocamlPackages.rpclib-lwt
- ocamlPackages.tls
- ocamlPackages.visitors
- satysfi

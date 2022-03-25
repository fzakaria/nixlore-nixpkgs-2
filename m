From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Fri, 25 Mar 2022 04:33:07 +0000
Message-ID: <162745.c1078645340@nixpkgs.nixlore.dev>
In-Reply-To: <162745@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#issuecomment-1078645340
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 162745` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- ikos
- ocamlPackages.wodan-irmin
- opa

  22 packages failed to build:

- ocamlPackages.arp
- ocamlPackages.cohttp-mirage
- ocamlPackages.conduit-mirage
- ocamlPackages.elina
- ocamlPackages.git-cohttp-unix
- ocamlPackages.git-paf
- ocamlPackages.git-unix
- ocamlPackages.irmin-containers
- ocamlPackages.irmin-git
- ocamlPackages.irmin-http
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.irmin-unix
- ocamlPackages.mirage-nat
- ocamlPackages.paf
- ocamlPackages.paf-cohttp
- ocamlPackages.paf-le
- ocamlPackages.tcpip
- ocamlPackages.tezos-mockup-proxy
- ocamlPackages.tezos-proxy
- ocamlPackages.tezos-rpc-http-client-unix
- ocamlPackages.tezos-signer-backends

  52 packages built:

- comby
- framac
- ocamlPackages.apron
- ocamlPackages.cohttp-async
- ocamlPackages.cohttp-lwt-unix
- ocamlPackages.conduit
- ocamlPackages.conduit-async
- ocamlPackages.conduit-lwt
- ocamlPackages.conduit-lwt-unix
- ocamlPackages.containers
- ocamlPackages.containers-data
- ocamlPackages.eliom
- ocamlPackages.ethernet
- ocamlPackages.facile
- ocamlPackages.graphql-cohttp
- ocamlPackages.hack_parallel
- ocamlPackages.irmin-graphql
- ocamlPackages.iter
- ocamlPackages.letsencrypt-app
- ocamlPackages.mccs
- ocamlPackages.mdx
- ocamlPackages.mirage-logs
- ocamlPackages.mirage-profile
- ocamlPackages.mirage-vnetif
- ocamlPackages.mlgmpidl
- ocamlPackages.nonstd
- ocamlPackages.ocsigen-start
- ocamlPackages.ocsigen-toolkit
- ocamlPackages.ocsigen_server
- ocamlPackages.odoc-parser
- ocamlPackages.opium
- ocamlPackages.opium_kernel
- ocamlPackages.pcap-format
- ocamlPackages.phylogenetics
- ocamlPackages.pipebang
- ocamlPackages.ppx_cstubs
- ocamlPackages.ppx_deriving_protobuf
- ocamlPackages.ppx_deriving_yaml
- ocamlPackages.printbox
- ocamlPackages.printbox-text
- ocamlPackages.resto-cohttp-self-serving-client
- ocamlPackages.resto-cohttp-server
- ocamlPackages.shared-memory-ring
- ocamlPackages.shared-memory-ring-lwt
- ocamlPackages.tsort
- ocamlPackages.ulex
- ocamlPackages.yaml
- ocamlPackages.yaml-sexp
- ocamlformat (ocamlformat_0_20_1)
- ocamlformat_0_19_0
- ocamlformat_0_20_0
- soupault

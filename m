From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Fri, 15 Apr 2022 02:04:20 +0000
Message-ID: <161977.c1099783306@nixpkgs.nixlore.dev>
In-Reply-To: <161977@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#issuecomment-1099783306
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 161977` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- coqPackages.coqtail-math
- framac
- why3

  86 packages built:

- compcert
- coq (coqPackages.coq ,coq_8_13)
- coqPackages.Cheerios
- coqPackages.CoLoR
- coqPackages.ITree
- coqPackages.InfSeqExt
- coqPackages.LibHyps
- coqPackages.QuickChick
- coqPackages.StructTact
- coqPackages.VST
- coqPackages.Verdi
- coqPackages.aac-tactics
- coqPackages.addition-chains
- coqPackages.autosubst
- coqPackages.bignums
- coqPackages.category-theory
- coqPackages.ceres
- coqPackages.compcert
- coqPackages.coq-bits
- coqPackages.coq-elpi
- coqPackages.coq-ext-lib
- coqPackages.coq-record-update
- coqPackages.coqeal
- coqPackages.coqhammer
- coqPackages.coqprime
- coqPackages.coquelicot
- coqPackages.corn
- coqPackages.deriving
- coqPackages.dpdgraph
- coqPackages.equations
- coqPackages.extructures
- coqPackages.flocq
- coqPackages.fourcolor
- coqPackages.gaia
- coqPackages.gaia-hydras
- coqPackages.gappalib
- coqPackages.goedel
- coqPackages.graph-theory
- coqPackages.hierarchy-builder
- coqPackages.hydra-battles
- coqPackages.interval
- coqPackages.iris
- coqPackages.itauto
- coqPackages.math-classes
- coqPackages.mathcomp
- coqPackages.mathcomp-abel
- coqPackages.mathcomp-algebra
- coqPackages.mathcomp-analysis
- coqPackages.mathcomp-bigenough
- coqPackages.mathcomp-character
- coqPackages.mathcomp-field
- coqPackages.mathcomp-fingroup
- coqPackages.mathcomp-finmap
- coqPackages.mathcomp-real-closed
- coqPackages.mathcomp-solvable
- coqPackages.ssreflect (coqPackages.mathcomp-ssreflect)
- coqPackages.mathcomp-tarjan
- coqPackages.mathcomp-word
- coqPackages.mathcomp-zify
- coqPackages.metalib
- coqPackages.multinomials
- coqPackages.odd-order
- coqPackages.paco
- coqPackages.paramcoq
- coqPackages.parsec
- coqPackages.pocklington
- coqPackages.reglang
- coqPackages.relation-algebra
- coqPackages.semantics
- coqPackages.serapi
- coqPackages.simple-io
- coqPackages.smpl
- coqPackages.stdpp
- coqPackages.tlc
- coqPackages.topology
- coqPackages.zorns-lemma
- coq_8_10
- coq_8_11
- coq_8_12
- coq_8_14
- coq_8_15
- coq_8_5
- coq_8_6
- coq_8_7
- coq_8_8
- coq_8_9

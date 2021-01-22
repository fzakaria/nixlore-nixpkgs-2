From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_2: 2.8.0 -> 2.8.2
Date: Fri, 22 Jan 2021 16:31:30 +0000
Message-ID: <110432.c765532323@nixpkgs.nixlore.dev>
In-Reply-To: <110432@nixpkgs.nixlore.dev>
References: <110432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110432#issuecomment-765532323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110432` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- liquidsoap
- python37Packages.guestfs
- python38Packages.guestfs
- python39Packages.guestfs

  6 packages failed to build and already failed to build on hydra master:

- framac: log was empty
- libbap: log was empty
- opa: log was empty
- orpie: log https://termbin.com/d3l4 <https://termbin.com/d3l4>
- satysfi: log was empty
- why3: log was empty

  4 packages failed to build and are new build failures:

- dune-release: log was empty
- python37Packages.bap: log was empty
- python38Packages.bap: log was empty
- python39Packages.bap: log was empty

23 packages built:

- acgtk
- beluga
- dot-merlin-reader
- dune_2
- eff
- flow
- fstar
- jackline
- obelisk
- ocaml-crunch
- ocaml-top
- ocamlformat
- ocamlformat_0_11_0
- ocamlformat_0_12
- ocamlformat_0_13_0
- ocamlformat_0_14_0
- ocamlformat_0_14_1
- ocamlformat_0_14_2
- ocamlformat_0_14_3
- ocamlformat_0_15_0
- patdiff
- reason
- stog

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20201205_a5d85d0 -> pre20210219_548437c
Date: Wed, 03 Feb 2021 17:33:38 +0000
Message-ID: <109309.c772687577@nixpkgs.nixlore.dev>
In-Reply-To: <109309@nixpkgs.nixlore.dev>
References: <109309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109309#issuecomment-772687577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109309` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- nix-exec

2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  2 packages failed to build and are new build failures:

- haskellPackages.hercules-ci-agent: log https://termbin.com/veld <https://termbin.com/veld>
- hercules-ci-agent: log https://termbin.com/j26h <https://termbin.com/j26h>

53 packages built:

- bundix
- cabal2nix
- cachix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- fusionInventory
- go2nix
- haskellPackages.cachix
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- hydra-unstable
- libnixxml
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixStable)
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-index
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-docker
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-serve
- nix-update
- nix-update-source
- nixFlakes (nixUnstable)
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- nixui
- python37Packages.nix-kernel
- python37Packages.nixpkgs
- python37Packages.pythonix
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- update-nix-fetchgit
- vgo2nix
- vulnix

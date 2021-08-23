From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: enable libgomp for musl targets
Date: Mon, 23 Aug 2021 09:42:57 +0000
Message-ID: <135360.c903609031@nixpkgs.nixlore.dev>
In-Reply-To: <135360@nixpkgs.nixlore.dev>
References: <135360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135360#issuecomment-903609031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 135360` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- ovftool

3 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test
- tests.trivial

  1 package failed to build and are new build failure:

- nixos-install-tools: log was empty

69 packages built:

- bundix
- busybox-sandbox-shell
- cabal2nix
- cachix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- fusionInventory
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- hubstaff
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
- nix-simple-deploy
- nix-template
- nix-update
- nix-update-source
- nixStatic
- nixUnstable
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- nixui
- nvfetcher
- pkgsStatic.stdenv
- python38Packages.nassl
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python38Packages.sslyze
- python39Packages.nassl
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- sslyze (python39Packages.sslyze)
- update-nix-fetchgit
- vgo2nix
- vulnix

From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc9: add patches required for target musl
Date: Thu, 29 Oct 2020 01:21:03 +0000
Message-ID: <101189.c718299534@nixpkgs.nixlore.dev>
In-Reply-To: <101189@nixpkgs.nixlore.dev>
References: <101189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101189#issuecomment-718299534
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101189` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- hydra-migration
- nix-exec

  2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  3 packages failed to build:

- crystal2nix
- fusionInventory
- python37Packages.nixpkgs

  55 packages built:

- bundix
- busybox-sandbox-shell
- cabal2nix
- cachix
- common-updater-scripts
- dep2nix
- disnix
- disnixos
- go2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hocker
- haskellPackages.nix-paths
- hercules-ci-agent
- hydra-unstable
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
- nixos-shell
- nixpkgs-review
- nixui
- pkgsMusl.stdenv
- pkgsStatic.stdenv
- python27Packages.nix-kernel
- python37Packages.nassl
- python37Packages.nix-kernel
- python37Packages.pythonix
- python37Packages.sslyze
- python38Packages.nassl
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- sslyze (python38Packages.sslyze)
- vgo2nix
- vulnix

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.2.0 -> 1.2.1
Date: Sun, 03 Jan 2021 08:57:52 +0000
Message-ID: <104039.c753587453@nixpkgs.nixlore.dev>
In-Reply-To: <104039@nixpkgs.nixlore.dev>
References: <104039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104039#issuecomment-753587453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104039` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nix-exec

  2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  5 packages failed to build:

- cachix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- hercules-ci-agent
- python37Packages.nixpkgs

  56 packages built:

- bundix
- busybox-sandbox-shell
- cabal2nix
- common-updater-scripts
- crystal2nix
- dep2nix
- disnix
- disnixos
- fusionInventory
- go2nix
- haskellPackages.hocker
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- hydra-unstable
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- musl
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
- python37Packages.nassl
- python37Packages.nix-kernel
- python37Packages.pythonix
- python37Packages.sslyze
- python38Packages.nassl
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- sslyze (python38Packages.sslyze)
- update-nix-fetchgit
- vgo2nix
- vscode-extensions.ms-python.python
- vulnix

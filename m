From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.2.0 -> 1.2.1
Date: Mon, 23 Nov 2020 16:19:41 +0000
Message-ID: <104039.c732266847@nixpkgs.nixlore.dev>
In-Reply-To: <104039@nixpkgs.nixlore.dev>
References: <104039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104039#issuecomment-732266847
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104039` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  5 packages failed to build:

- fusionInventory
- haskellPackages.hercules-ci-agent
- hercules-ci-agent
- nix-exec
- python37Packages.nixpkgs

  57 packages built:

- bundix
- busybox-sandbox-shell
- cabal2nix
- cachix
- common-updater-scripts
- crystal2nix
- dep2nix
- disnix
- disnixos
- go2nix
- haskellPackages.cachix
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

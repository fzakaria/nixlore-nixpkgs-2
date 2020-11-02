From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: 3.0pre20201020_e0ca98c -> 2.4pre20201102_550e11f
Date: Mon, 02 Nov 2020 21:48:37 +0000
Message-ID: <102532.r522017445@nixpkgs.nixlore.dev>
In-Reply-To: <102532@nixpkgs.nixlore.dev>
References: <102532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102532#pullrequestreview-522017445
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.

---

Result of `nixpkgs-review pr 102532` [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nix-exec

  2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  2 packages failed to build:

- fusionInventory
- python37Packages.nixpkgs

  49 packages built:

- bundix
- cabal2nix
- cachix
- common-updater-scripts
- crystal2nix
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
- python27Packages.nix-kernel
- python37Packages.nix-kernel
- python37Packages.pythonix
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- vgo2nix
- vulnix

Reviewed-by: cole-h <cole-h@users.noreply.github.com>

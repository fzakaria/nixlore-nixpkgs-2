From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix_2_10: enable LTO in GCC builds
Date: Thu, 14 Jul 2022 22:44:10 +0000
Message-ID: <181535.c1184963217@nixpkgs.nixlore.dev>
In-Reply-To: <181535@nixpkgs.nixlore.dev>
References: <181535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181535#issuecomment-1184963217
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 181535` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- nix-direnv-flakes
- nix-review
- nixFlakes
- nixStable
- nixUnstable
- nix_2_10
- nix_2_8
- nix_2_9

  1 package blacklisted:

- nixos-install-tools

  1 package failed to build:

- nixStatic

  56 packages built:

- appvm
- bundix
- cabal2nix
- cached-nix-shell
- colmena
- comma
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- fusionInventory
- go2nix
- libnixxml
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix
- nix-binary-cache
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-eval-jobs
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
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- node2nix
- npins
- nuget-to-nix
- nvfetcher
- prefetch-yarn-deps
- python310Packages.nix-kernel
- python39Packages.nix-kernel
- terranix
- update-nix-fetchgit
- vgo2nix
- vulnix
- wp4nix
- yarn2nix

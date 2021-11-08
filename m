From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix_2_4: 2.4pre-rc1 -> 2.4
Date: Mon, 08 Nov 2021 02:51:00 +0000
Message-ID: <144831.c962764936@nixpkgs.nixlore.dev>
In-Reply-To: <144831@nixpkgs.nixlore.dev>
References: <144831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144831#issuecomment-962764936
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 144831` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nixos-install-tools

  57 packages built:

- bundix
- cabal2nix
- cachix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- fusionInventory
- go2nix
- hci
- hercules-ci-agent
- hubstaff
- libnixxml
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixStable ,nix_2_3)
- nix-binary-cache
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
- nix_2_4 (nixFlakes)
- nixStatic
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-shell
- nixui
- nvfetcher
- prefetch-yarn-deps
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- update-nix-fetchgit
- vgo2nix
- vulnix
- yarn2nix

Ignore `nixos-install-tools` failure: https://github.com/NixOS/nixpkgs/pull/144831#issuecomment-962531094

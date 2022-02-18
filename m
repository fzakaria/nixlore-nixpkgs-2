From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: 2.6.0 -> 2.6.1
Date: Fri, 18 Feb 2022 18:56:21 +0000
Message-ID: <160587.c1045015040@nixpkgs.nixlore.dev>
In-Reply-To: <160587@nixpkgs.nixlore.dev>
References: <160587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160587#issuecomment-1045015040
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 160587` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover
- nixui
- ovftool

  3 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  2 packages failed to build:

- nix-doc
- nix-plugins

  67 packages built:

- bundix
- cabal2nix
- cached-nix-shell
- comma
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- fusionInventory
- gnome.gnome-packagekit
- gnome.gnome-software
- simple-scan (gnome.simple-scan)
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.nix-paths
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- hubstaff
- hydra-unstable
- libnixxml
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.packagekit-qt (libsForQt515.packagekit-qt ,plasma5Packages.packagekit-qt)
- libsForQt512.packagekit-qt
- libsForQt514.packagekit-qt
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixVersions.nix_2_6 ,nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-index
- nix-pin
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
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- nvfetcher
- packagekit
- pantheon.appcenter
- pantheon.elementary-onboarding
- prefetch-yarn-deps
- python310Packages.nix-kernel
- python39Packages.nix-kernel
- rnix-lsp
- system-config-printer
- terranix
- tests.trivial-builders.references
- update-nix-fetchgit
- vgo2nix
- vulnix
- yarn2nix

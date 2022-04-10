From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.34.1 -> 1.35.0
Date: Sun, 10 Apr 2022 18:54:52 +0000
Message-ID: <167361.c1094347934@nixpkgs.nixlore.dev>
In-Reply-To: <167361@nixpkgs.nixlore.dev>
References: <167361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167361#issuecomment-1094347934
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 167361` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover
- nixui

  3 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  4 packages failed to build:

- haskellPackages.nvfetcher
- hydra-unstable
- nvfetcher
- system-config-printer

  103 packages built:

- abuild
- bootiso
- bundix
- busybox
- busybox-sandbox-shell
- cabal2nix
- cached-nix-shell
- cachix
- comma
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- epson-escpr2
- fcron
- fusionInventory
- gnome.gnome-packagekit
- gnome.gnome-software
- simple-scan (gnome.simple-scan)
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- hci
- hercules-ci-agent
- hip
- home-manager
- hubstaff
- lazpaint
- libnixxml
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.packagekit-qt (libsForQt515.packagekit-qt ,plasma5Packages.packagekit-qt)
- libsForQt512.packagekit-qt
- libsForQt514.packagekit-qt
- lightdm
- lightdm-enso-os-greeter
- lightdm-mini-greeter
- lightdm-tiny-greeter
- lightdm_gtk_greeter
- lightdm_qt
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- molly-guard
- nix (nixVersions.nix_2_7 ,nixVersions.stable)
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
- nixStatic
- nixVersions.nix_2_3
- nixVersions.nix_2_4
- nixVersions.nix_2_5
- nixVersions.nix_2_6
- nixVersions.unstable
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- node2nix
- packagekit
- pantheon.appcenter
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pipework
- prefetch-yarn-deps
- python310Packages.nix-kernel
- python310Packages.nixpkgs
- python310Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- rnix-lsp
- rocminfo
- terranix
- tests.trivial-builders.references
- update-nix-fetchgit
- vgo2nix
- vulnix
- yarn2nix

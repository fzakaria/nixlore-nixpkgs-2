From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: apply patch for pkg-config path
Date: Tue, 30 Mar 2021 11:54:31 +0000
Message-ID: <117986.c810159543@nixpkgs.nixlore.dev>
In-Reply-To: <117986@nixpkgs.nixlore.dev>
References: <117986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117986#issuecomment-810159543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117986` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- nix-exec

2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  2 packages failed to build and already failed to build on hydra master:

- dydisnix: log was empty
- libnixxml: log was empty

  2 packages failed to build and are new build failures:

- yuzu-ea: log was empty
- yuzu-mainline: log was empty

77 packages built:

- bear
- bundix
- cabal2nix
- cachix
- common-updater-scripts
- cpp-ipfs-api
- crate2nix
- crystal2nix
- dep2nix
- disnix
- disnixos
- fusionInventory
- giada
- go2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- hydra-unstable
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- mtxclient
- nheko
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
- nlohmann_json
- nwg-launchers
- openrct2
- poedit
- pothos
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- sycl-info
- toxvpn
- update-nix-fetchgit
- vgo2nix
- vulnix

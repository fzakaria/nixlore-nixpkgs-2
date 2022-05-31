From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.8.0 -> 2.9.0
Date: Tue, 31 May 2022 14:00:33 +0000
Message-ID: <175541.c1142176230@nixpkgs.nixlore.dev>
In-Reply-To: <175541@nixpkgs.nixlore.dev>
References: <175541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175541#issuecomment-1142176230
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 175541` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- crystal2nix

  50 packages failed to build:

- bundix
- cabal2nix
- colmena
- comma
- common-updater-scripts
- crate2nix
- dep2nix
- dydisnix
- go2nix
- libnixxml
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixStatic)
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
- yarn2nix

  1 package built:

- nixVersions.nix_2_8

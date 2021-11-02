From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 18:26:26 +0000
Message-ID: <144197.c958019387@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-958019387
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 144197` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  41 packages failed to build:

- bundix
- cabal2nix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- go2nix
- libnixxml
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixFlakes ,nixStable ,nix_2_4)
- nix-bundle
- nix-direnv
- nix-du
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
- nixos-generators
- nixos-rebuild
- nixos-shell
- nvfetcher
- prefetch-yarn-deps
- python38Packages.nix-kernel
- python39Packages.nix-kernel
- update-nix-fetchgit
- vgo2nix
- vulnix
- yarn2nix

  1 package built:

- nix_2_3

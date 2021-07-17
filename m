From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: don't fetch everything when given a hash
Date: Sat, 17 Jul 2021 13:26:34 +0000
Message-ID: <130040.c881898937@nixpkgs.nixlore.dev>
In-Reply-To: <130040@nixpkgs.nixlore.dev>
References: <130040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130040#issuecomment-881898937
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130040` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- haskellPackages.update-nix-fetchgit
- update-nix-fetchgit

  13 packages built:

- bundix
- cabal2nix
- crate2nix
- crystal2nix
- dep2nix
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.nvfetcher
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update-source
- nvfetcher
- vgo2nix

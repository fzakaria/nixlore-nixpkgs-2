From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 6.2.2 -> 6.2.3
Date: Fri, 07 Oct 2022 15:41:18 +0000
Message-ID: <194381.c1271755760@nixpkgs.nixlore.dev>
In-Reply-To: <194381@nixpkgs.nixlore.dev>
References: <194381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194381#issuecomment-1271755760
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 194381` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- mozphab

  6 packages failed to build:

- git-cinnabar
- haskell-language-server
- haskellPackages.haskell-language-server
- python310Packages.python-hglib
- python39Packages.python-hglib
- sourcehut.hgsrht

  35 packages built:

- bumpver
- cabal2nix
- dep2nix
- devpi-client
- dune-release
- git-fast-export
- git-remote-hg
- haskellPackages.cabal2nix-unstable
- haskellPackages.hls-gadt-plugin
- haskellPackages.hls-haddock-comments-plugin
- haskellPackages.hls-refactor-plugin
- haskellPackages.hls-rename-plugin
- haskellPackages.hls-retrie-plugin
- haskellPackages.hls-splice-plugin
- haskellPackages.hls-tactics-plugin
- haskellPackages.retrie
- hound
- mbed-cli
- mercurial (python310Packages.mercurial)
- mercurialFull
- nbstripout
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-update-source
- powerline (python310Packages.powerline)
- python310Packages.hg-evolve
- python310Packages.hg-git
- python310Packages.hglib
- ydiff (python310Packages.ydiff)
- python39Packages.hg-evolve
- python39Packages.hg-git
- python39Packages.hglib
- python39Packages.mercurial
- python39Packages.powerline
- python39Packages.ydiff

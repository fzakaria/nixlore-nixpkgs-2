From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: use working patch links
Date: Mon, 21 Jun 2021 12:28:53 +0000
Message-ID: <127620.c864993857@nixpkgs.nixlore.dev>
In-Reply-To: <127620@nixpkgs.nixlore.dev>
References: <127620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127620#issuecomment-864993857
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127620` at d8b597e9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  43 packages failed to build:

- bumpver <https://gist.github.com/494701519f6d41e62ec98118113aa311>
- cabal2nix <https://gist.github.com/c31f6c3de58c95f5b14742a139fc0973>
- dep2nix <https://gist.github.com/27475ff1dd85e60b79b0519377918ad3>
- devpi-client <https://gist.github.com/98c53e0be91cf2a119d96adaa8600690>
- dune-release <https://gist.github.com/c9d6be9c3ff9eb538d56f36c8aa03675>
- git-cinnabar <https://gist.github.com/1546d70534ee7458eb57e287d14ba831>
- git-remote-hg <https://gist.github.com/d0a0c0ab1567b52086f923fcfd9a3f17>
- haskell-language-server <https://gist.github.com/7b5bf7534cddc2ac76f21d3bcdc4b633>
- haskellPackages.cabal2nix-unstable <https://gist.github.com/a6e863a9ebb4bd6a6df4c3650868eb99>
- haskellPackages.ghcide <https://gist.github.com/3bee0162dcf68d9b403a3daaa3fc82e8>
- haskellPackages.haskell-language-server <https://gist.github.com/7b4913674db92d1ba21204cf7aaf8383>
- haskellPackages.hls-brittany-plugin <https://gist.github.com/7b9322bbf69e52bde40f10cc76052cc0>
- haskellPackages.hls-class-plugin <https://gist.github.com/57b8de0ccb84eceb8f7a4d68de9507fd>
- haskellPackages.hls-eval-plugin <https://gist.github.com/469f985f9c6d713e2dd74af6ca712c1c>
- haskellPackages.hls-explicit-imports-plugin <https://gist.github.com/f3e7dab28d469710149bf7506f637670>
- haskellPackages.hls-haddock-comments-plugin <https://gist.github.com/f8236a6bc90194e3ff0154c033be79d7>
- haskellPackages.hls-hlint-plugin <https://gist.github.com/2be3b1441a635d1c255da34cf8975db3>
- haskellPackages.hls-retrie-plugin <https://gist.github.com/e5c3253d848bce3e7a76900d7f8a7ccb>
- haskellPackages.hls-splice-plugin <https://gist.github.com/069bbb45736900f6b71fe8b84ce68561>
- haskellPackages.hls-stylish-haskell-plugin <https://gist.github.com/dc0f0e03382a005b504ce53c08351cdc>
- haskellPackages.hls-tactics-plugin <https://gist.github.com/591b3ebafe5be8993c6cf29eb9124809>
- haskellPackages.hls-test-utils <https://gist.github.com/018cd6d8d4b5e8fa7eccc54298da7acb>
- haskellPackages.retrie <https://gist.github.com/4498de1f0d50e9f4c4c5f10cc50f7f5c>
- hound <https://gist.github.com/be0c6c5264bb9aa191907c8165f8b352>
- hydra-unstable <https://gist.github.com/50a91cdbdd0c237ec0c2d356132e78eb>
- mbed-cli <https://gist.github.com/6688ebe27ebbe79a9824f101b967eb26>
- mercurial <https://gist.github.com/08f1f918d24318ad9e00f84f1ebff572> (python38Packages.mercurial)
- mercurialFull <https://gist.github.com/80cefc9bebca528301a0740d1a940e31>
- nbstripout <https://gist.github.com/8ba9b57ab29fb533a0e5f0907b2a9777>
- nix-prefetch-hg <https://gist.github.com/85162408be5d2c2c25f7a8eb3fe42658>
- nix-prefetch-scripts <https://gist.github.com/bc78e93ffe5ad2e678122b2fdaafe0d8>
- nix-update-source <https://gist.github.com/87ffb44ade5516e7f761c189d5993376>
- patroni <https://gist.github.com/e6492fba76e829d367845fec7a4d7ddd>
- powerline <https://gist.github.com/fe61de1097197a4bd2baf9d0fd6cf5c6> (python38Packages.powerline)
- python38Packages.hg-evolve <https://gist.github.com/e144dc85382c00290b7f5136c14080aa>
- python38Packages.hglib <https://gist.github.com/5b73b18b7308e7c7497dca3ebececb2f>
- ydiff <https://gist.github.com/39f0af7e04fcde63d4b8b8e927b738bb> (python38Packages.ydiff)
- python39Packages.hg-evolve <https://gist.github.com/3cb2a615c75122964bfd555be7028bae>
- python39Packages.hglib <https://gist.github.com/a1f104af4f09e1d17d3cecbf61502a65>
- python39Packages.mercurial <https://gist.github.com/69c69df25375d9b51db5f70ba9a7d43d>
- python39Packages.powerline <https://gist.github.com/0504ed72e55e75e9ee4f897acfc0f17d>
- python39Packages.ydiff <https://gist.github.com/9f5b39382a24f43921230f96829cde58>
- sourcehut.hgsrht <https://gist.github.com/7d2781199c1d36dc6c9ca5e2813007ac>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127620` at f845709e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- hydra-unstable <https://gist.github.com/7f8c33280cb95ca01f3f8d7ecc1a8747>

  42 packages built successfully:

- bumpver
- cabal2nix
- dep2nix
- devpi-client
- dune-release
- git-cinnabar
- git-remote-hg
- haskell-language-server
- haskellPackages.cabal2nix-unstable
- haskellPackages.ghcide
- haskellPackages.haskell-language-server
- haskellPackages.hls-brittany-plugin
- haskellPackages.hls-class-plugin
- haskellPackages.hls-eval-plugin
- haskellPackages.hls-explicit-imports-plugin
- haskellPackages.hls-haddock-comments-plugin
- haskellPackages.hls-hlint-plugin
- haskellPackages.hls-retrie-plugin
- haskellPackages.hls-splice-plugin
- haskellPackages.hls-stylish-haskell-plugin
- haskellPackages.hls-tactics-plugin
- haskellPackages.hls-test-utils
- haskellPackages.retrie
- hound
- mbed-cli
- mercurial (python38Packages.mercurial)
- mercurialFull
- nbstripout
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-update-source
- patroni
- powerline (python38Packages.powerline)
- python38Packages.hg-evolve
- python38Packages.hglib
- ydiff (python38Packages.ydiff)
- python39Packages.hg-evolve
- python39Packages.hglib
- python39Packages.mercurial
- python39Packages.powerline
- python39Packages.ydiff
- sourcehut.hgsrht

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

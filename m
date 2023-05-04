From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 6.4.2 -> 6.4.3
Date: Thu, 04 May 2023 16:31:22 +0000
Message-ID: <229892.c1535049042@nixpkgs.nixlore.dev>
In-Reply-To: <229892@nixpkgs.nixlore.dev>
References: <229892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229892#issuecomment-1535049042
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
8 packages failed to build:
devpi-client devpi-client.dist python310Packages.hg-git python310Packages.hg-git.dist python311Packages.hg-git python311Packages.hg-git.dist python311Packages.hglib python311Packages.hglib.dist

72 packages built:
bumpver bumpver.dist cabal2nix dep2nix dune-release git-fast-export git-remote-hg git-remote-hg.dist haskell-language-server haskellPackages.cabal2nix-unstable haskellPackages.haskell-language-server haskellPackages.haskell-language-server.doc haskellPackages.hls-gadt-plugin haskellPackages.hls-gadt-plugin.doc haskellPackages.hls-refactor-plugin haskellPackages.hls-refactor-plugin.doc haskellPackages.hls-rename-plugin haskellPackages.hls-rename-plugin.doc haskellPackages.hls-retrie-plugin haskellPackages.hls-retrie-plugin.doc haskellPackages.hls-splice-plugin haskellPackages.hls-splice-plugin.doc haskellPackages.retrie haskellPackages.retrie.doc hound hydra_unstable ikiwiki-full mbed-cli mbed-cli.dist mercurial mercurialFull mozphab mozphab.dist nbstripout nbstripout.dist nix-init nix-prefetch-hg nix-prefetch-scripts nix-update-source nix-update-source.dist nurl patroni patroni.dist powerline powerline.dist python310Packages.hg-evolve python310Packages.hg-evolve.dist python310Packages.hglib python310Packages.hglib.dist python310Packages.python-hglib python310Packages.python-hglib.dist python310Packages.versioningit python310Packages.versioningit.dist ydiff ydiff.dist python311Packages.hg-evolve python311Packages.hg-evolve.dist python311Packages.mercurial python311Packages.python-hglib python311Packages.python-hglib.dist python311Packages.versioningit python311Packages.versioningit.dist python311Packages.ydiff python311Packages.ydiff.dist sourcehut.hgsrht sourcehut.hgsrht.dist streamlink streamlink-twitch-gui-bin streamlink.dist tortoisehg tortoisehg.dist wtwitch
```

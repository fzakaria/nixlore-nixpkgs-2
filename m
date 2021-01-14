From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20201205_a5d85d0 -> pre20210219_548437c
Date: Thu, 14 Jan 2021 14:26:19 +0000
Message-ID: <109309.c760229850@nixpkgs.nixlore.dev>
In-Reply-To: <109309@nixpkgs.nixlore.dev>
References: <109309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109309#issuecomment-760229850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109309` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- fusionInventory
- nix-exec
- nixui

  51 packages failed to build and are new build failures:

- bundix: log was empty
- cabal2nix: log was empty
- cachix: log was empty
- crate2nix: log was empty
- crystal2nix: log was empty
- dep2nix: log was empty
- disnix: log was empty
- dydisnix: log was empty
- go2nix: log was empty
- haskellPackages.cachix: log was empty
- haskellPackages.hercules-ci-agent: log was empty
- haskellPackages.nix-paths: log was empty
- haskellPackages.update-nix-fetchgit: log was empty
- hercules-ci-agent: log was empty
- libnixxml: log was empty
- nix: log https://termbin.com/wn4l <https://termbin.com/wn4l>
- (nixStable): log was empty
- nix-bundle: log was empty
- nix-direnv: log was empty
- nix-doc: log was empty
- nix-du: log was empty
- nix-index: log was empty
- nix-pin: log was empty
- nix-plugins: log was empty
- nix-prefetch-bzr: log was empty
- nix-prefetch-cvs: log was empty
- nix-prefetch-docker: log was empty
- nix-prefetch-git: log was empty
- nix-prefetch-hg: log was empty
- nix-prefetch-scripts: log was empty
- nix-prefetch-svn: log was empty
- nix-serve: log was empty
- nix-update: log was empty
- nix-update-source: log was empty
- nixFlakes: log https://termbin.com/h2iy <https://termbin.com/h2iy>
- (nixUnstable): log was empty
- nixos-generators: log was empty
- nixos-shell: log was empty
- nixpkgs-review: log was empty
- python37Packages.nix-kernel: log was empty
- python37Packages.nixpkgs: log was empty
- python37Packages.pythonix: log was empty
- python38Packages.nix-kernel: log was empty
- python38Packages.nixpkgs: log was empty
- python38Packages.pythonix: log was empty
- python39Packages.nix-kernel: log was empty
- python39Packages.nixpkgs: log was empty
- python39Packages.pythonix: log was empty
- update-nix-fetchgit: log was empty
- vgo2nix: log was empty
- vulnix: log was empty

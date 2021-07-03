From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastimport: requires Python >= 3.5
Date: Sat, 03 Jul 2021 14:42:58 +0000
Message-ID: <129131.c873417423@nixpkgs.nixlore.dev>
In-Reply-To: <129131@nixpkgs.nixlore.dev>
References: <129131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129131#issuecomment-873417423
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129131` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages failed to build:

- breezy (python38Packages.breezy)
- cabal2nix
- dep2nix
- devpi-client
- errbot
- flatpak-builder
- haskellPackages.cabal2nix-unstable
- hydra-unstable
- klaus (python38Packages.klaus)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python38Packages.check-manifest
- python38Packages.dulwich
- python39Packages.breezy
- python39Packages.check-manifest
- python39Packages.dulwich
- python39Packages.klaus
- rabbitvcs
- reno
- vcstool
- xandikos

  2 packages built:

- python38Packages.fastimport
- python39Packages.fastimport

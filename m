From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.dulwich: 0.20.11 -> 0.20.14
Date: Mon, 30 Nov 2020 00:48:33 +0000
Message-ID: <105388.c735488342@nixpkgs.nixlore.dev>
In-Reply-To: <105388@nixpkgs.nixlore.dev>
References: <105388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105388#issuecomment-735488342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105388` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cabal2nix

  16 packages built:

- breezy (python38Packages.breezy)
- dep2nix
- devpi-client
- klaus (python38Packages.klaus)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python37Packages.breezy
- python37Packages.check-manifest
- python37Packages.dulwich
- python37Packages.klaus
- python38Packages.check-manifest
- python38Packages.dulwich
- reno
- vcstool
- xandikos

Edit: Did not get a log why cabal2nix failed.

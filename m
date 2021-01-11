From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add lfs support
Date: Mon, 11 Jan 2021 17:30:02 +0000
Message-ID: <105998.c758104771@nixpkgs.nixlore.dev>
In-Reply-To: <105998@nixpkgs.nixlore.dev>
References: <105998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105998#issuecomment-758104771
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebuilds are related to other scripts which depend on this script
```
12 packages built:
bundix cabal2nix crate2nix crystal2nix dep2nix go2nix haskellPackages.update-nix-fetchgit nix-prefetch-git nix-prefetch-scripts nix-update-source update-nix-fetchgit vgo2nix
```

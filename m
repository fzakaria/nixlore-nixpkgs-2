From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breezy: 3.2.0 -> 3.2.1
Date: Fri, 09 Jul 2021 21:21:19 +0000
Message-ID: <129767.r703399913@nixpkgs.nixlore.dev>
In-Reply-To: <129767@nixpkgs.nixlore.dev>
References: <129767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129767#pullrequestreview-703399913
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/129767

1 package failed to build:
devpi-client

13 packages built:
breezy cabal2nix dep2nix flatpak-builder haskellPackages.cabal2nix-unstable hydra-unstable nix-prefetch-bzr nix-prefetch-scripts nix-update-source python38Packages.check-manifest python39Packages.breezy python39Packages.check-manifest vcstool
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

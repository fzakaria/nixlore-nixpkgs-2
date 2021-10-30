From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 0.20.25 -> 0.20.26
Date: Sat, 30 Oct 2021 20:19:17 +0000
Message-ID: <143881.r793612111@nixpkgs.nixlore.dev>
In-Reply-To: <143881@nixpkgs.nixlore.dev>
References: <143881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143881#pullrequestreview-793612111
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/143881

1 package failed to build:
devpi-client

22 packages built:
breezy cabal2nix dep2nix errbot flatpak-builder hydra-unstable klaus nix-prefetch-bzr nix-prefetch-scripts nix-update-source python38Packages.breezy python38Packages.check-manifest python38Packages.dulwich python38Packages.hg-git python38Packages.klaus python39Packages.check-manifest python39Packages.dulwich python39Packages.hg-git rabbitvcs reno vcstool xandikos
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

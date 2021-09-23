From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.wadllib: 1.3.5 -> 1.3.6
Date: Thu, 23 Sep 2021 06:46:11 +0000
Message-ID: <139091.r761638885@nixpkgs.nixlore.dev>
In-Reply-To: <139091@nixpkgs.nixlore.dev>
References: <139091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139091#pullrequestreview-761638885
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/139091

1 package failed to build:
devpi-client

18 packages built:
breezy cabal2nix dep2nix flatpak-builder hydra-unstable nix-prefetch-bzr nix-prefetch-scripts nix-update-source python38Packages.breezy python38Packages.check-manifest python38Packages.launchpadlib python38Packages.lazr-restfulclient python38Packages.wadllib python39Packages.check-manifest python39Packages.launchpadlib python39Packages.lazr-restfulclient python39Packages.wadllib vcstool
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 8.1 -> 8.3
Date: Mon, 13 Mar 2023 05:20:49 +0000
Message-ID: <219758.c1465531265@nixpkgs.nixlore.dev>
In-Reply-To: <219758@nixpkgs.nixlore.dev>
References: <219758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219758#issuecomment-1465531265
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 219758` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- lutris
- lutris-free
- lutris-unwrapped
- pipelight
- winbox
- wine-staging (winePackages.stagingFull)
- wine64Packages.staging
- wine64Packages.stagingFull
- winePackages.staging
- wineWowPackages.staging
- wineWowPackages.stagingFull
- yabridge
- yabridgectl

  7 packages built:

- grapejuice
- wine64Packages.unstable
- wine64Packages.unstableFull
- winePackages.unstable
- winePackages.unstableFull
- wineWowPackages.unstable
- wineWowPackages.unstableFull

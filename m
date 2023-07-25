From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winePackages.{unstable,staging}: 8.10 -> 8.13
Date: Tue, 25 Jul 2023 08:28:19 +0000
Message-ID: <245043.c1649366245@nixpkgs.nixlore.dev>
In-Reply-To: <245043@nixpkgs.nixlore.dev>
References: <245043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245043#issuecomment-1649366245
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 245043` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- pipelight
- winbox
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- wine64Packages.staging
- wine64Packages.stagingFull
- winePackages.staging
- winePackages.unstableFull
- wineWow64Packages.staging
- wineWow64Packages.stagingFull
- wineWowPackages.staging
- wineWowPackages.stagingFull
- wineWowPackages.unstableFull
- wineWowPackages.waylandFull
- yabridge
- yabridgectl

  8 packages built:

- grapejuice
- grapejuice.dist
- wine64Packages.unstable
- wine64Packages.unstableFull
- winePackages.unstable
- wineWow64Packages.unstable
- wineWow64Packages.unstableFull
- wineWowPackages.unstable

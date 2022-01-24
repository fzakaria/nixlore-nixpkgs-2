From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wine-wayland: added derivation for building the experimental Wayland driver for Wine
Date: Mon, 24 Jan 2022 01:10:08 +0000
Message-ID: <153932.c1019622075@nixpkgs.nixlore.dev>
In-Reply-To: <153932@nixpkgs.nixlore.dev>
References: <153932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153932#issuecomment-1019622075
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 153932` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- lutris
- lutris-free
- lutris-unwrapped

  2 packages failed to build:

- winePackages.wayland
- wineWowPackages.waylandFull

  27 packages built:

- bottles
- grapejuice
- pipelight
- playonlinux
- q4wine
- winbox
- wine (winePackages.full ,winePackages.stableFull ,winePackages.unstableFull)
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- wine64 (wine64Packages.full ,wine64Packages.stableFull ,wine64Packages.unstableFull)
- wine64Packages.base (wine64Packages.stable ,wine64Packages.unstable)
- wine64Packages.minimal
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.wayland
- wine64Packages.waylandFull
- winePackages.base (winePackages.stable ,winePackages.unstable)
- winePackages.minimal
- winePackages.staging
- wineWowPackages.base (wineWowPackages.stable ,wineWowPackages.unstable)
- wineWowPackages.full (wineWowPackages.stableFull ,wineWowPackages.unstableFull)
- wineWowPackages.minimal
- wineWowPackages.staging
- wineWowPackages.stagingFull
- wineWowPackages.wayland
- yabridge
- yabridgectl

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine{Unstable,Staging}: 7.10 -> 7.12; vkd3d: 1.3 -> 1.4
Date: Thu, 14 Jul 2022 21:16:17 +0000
Message-ID: <181476.c1184903549@nixpkgs.nixlore.dev>
In-Reply-To: <181476@nixpkgs.nixlore.dev>
References: <181476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181476#issuecomment-1184903549
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 181476` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- wineWayland

  2 packages failed to build:

- airwave
- yabridge

  27 packages built:

- grapejuice
- lutris
- lutris-free
- lutris-unwrapped
- pipelight
- playonlinux
- q4wine
- winbox
- wine (winePackages.stableFull)
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- wine64 (wine64Packages.stableFull)
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
- wine64Packages.unstableFull
- wine64Packages.waylandFull
- winePackages.staging
- winePackages.unstable
- winePackages.unstableFull
- wineWowPackages.full (wineWowPackages.stableFull)
- wineWowPackages.staging
- wineWowPackages.stagingFull
- wineWowPackages.unstable
- wineWowPackages.unstableFull
- wineWowPackages.waylandFull
- yabridgectl

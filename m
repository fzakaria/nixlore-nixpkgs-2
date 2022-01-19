From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wineStable: 6.0.2 -> 7.0 / wine{Unstable,Staging}: 7.0-rc6 -> 7.0
Date: Wed, 19 Jan 2022 08:31:02 +0000
Message-ID: <155529.c1016198619@nixpkgs.nixlore.dev>
In-Reply-To: <155529@nixpkgs.nixlore.dev>
References: <155529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155529#issuecomment-1016198619
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 155529` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- airwave

  27 packages built:

- bottles
- grapejuice
- lutris
- lutris-free
- lutris-unwrapped
- pipelight
- playonlinux
- q4wine
- winbox
- wine (winePackages.stableFull ,winePackages.unstableFull)
- wine-staging (winePackages.stagingFull)
- wine64 (wine64Packages.stableFull ,wine64Packages.unstableFull)
- wine64Packages.base (wine64Packages.stable ,wine64Packages.unstable)
- winePackages.fonts (wine64Packages.fonts ,wineWowPackages.fonts)
- wine64Packages.minimal
- wine64Packages.staging
- wine64Packages.stagingFull
- winePackages.base (winePackages.stable ,winePackages.unstable)
- winePackages.minimal
- winePackages.staging
- wineWowPackages.base (wineWowPackages.stable ,wineWowPackages.unstable)
- wineWowPackages.full (wineWowPackages.stableFull ,wineWowPackages.unstableFull)
- wineWowPackages.minimal
- wineWowPackages.staging
- wineWowPackages.stagingFull
- yabridge
- yabridgectl

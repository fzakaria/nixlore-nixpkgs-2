From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wineStable: 6.0.2 -> 7.0 / wine{Unstable,Staging}: 7.0-rc6 -> 7.0
Date: Sun, 23 Jan 2022 20:36:40 +0000
Message-ID: <155529.c1019562228@nixpkgs.nixlore.dev>
In-Reply-To: <155529@nixpkgs.nixlore.dev>
References: <155529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155529#issuecomment-1019562228
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 155529` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- lutris
- lutris-free
- lutris-unwrapped

  24 packages built:

- bottles
- grapejuice
- pipelight
- playonlinux
- q4wine
- winbox
- wine (winePackages.full ,winePackages.stableFull ,winePackages.unstableFull)
- wine-staging (winePackages.stagingFull)
- wine64 (wine64Packages.full ,wine64Packages.stableFull ,wine64Packages.unstableFull)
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

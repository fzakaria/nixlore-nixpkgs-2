From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineStable: 6.0.1 -> 6.0.2
Date: Sat, 06 Nov 2021 14:43:10 +0000
Message-ID: <144844.c962461614@nixpkgs.nixlore.dev>
In-Reply-To: <144844@nixpkgs.nixlore.dev>
References: <144844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144844#issuecomment-962461614
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 144844` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built:

- bottles
- playonlinux
- wine (winePackages.full ,winePackages.stableFull)
- wine64 (wine64Packages.full ,wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- winePackages.fonts (wine64Packages.fonts ,wineWowPackages.fonts)
- wine64Packages.minimal
- winePackages.base (winePackages.stable)
- winePackages.minimal
- wineWowPackages.base (wineWowPackages.stable)
- wineWowPackages.full (wineWowPackages.stableFull)
- wineWowPackages.minimal
- winetricks

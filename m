From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: fix opening orca screen reader settings from kde systemsettings and kcmshell5 in kcm_access kcm
Date: Sun, 12 Mar 2023 20:09:58 +0000
Message-ID: <219498.c1465288470@nixpkgs.nixlore.dev>
In-Reply-To: <219498@nixpkgs.nixlore.dev>
References: <219498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219498#issuecomment-1465288470
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was broken, and fixed by this PR? Were Orca settings missing from the KDE settings?

Result of `nixpkgs-review pr 219498` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- libsForQt5.bismuth (plasma5Packages.bismuth)
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- libsForQt5.krohnkite (plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces (plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (plasma5Packages.kwin-tiling)
- libsForQt5.kzones (plasma5Packages.kzones)
- libsForQt5.parachute (plasma5Packages.parachute)
- libsForQt5.plasma-disks (plasma5Packages.plasma-disks)
- libsForQt5.systemsettings (plasma5Packages.systemsettings)

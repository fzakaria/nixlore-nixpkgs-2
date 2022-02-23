From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moltenvk: 1.1.7 -> 1.1.8
Date: Wed, 23 Feb 2022 19:36:14 +0000
Message-ID: <161546.c1049141969@nixpkgs.nixlore.dev>
In-Reply-To: <161546@nixpkgs.nixlore.dev>
References: <161546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161546#issuecomment-1049141969
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 161546` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- airshipper
- ajour
- fast-cli
- firefox-esr-91-unwrapped
- firefox-esr-unwrapped
- firefox-unwrapped
- firefoxPackages.firefox
- firefoxPackages.firefox-esr-91
- firefoxPackages.librewolf
- labwc
- librewolf-unwrapped
- lightly-qt
- puppeteer-cli
- qtile
- sharedown
- sway-contrib.grimshot
- vimix-gtk-themes
- waybar
- whitesur-gtk-theme
- xulrunner

  2 packages failed to build:

- libplacebo
- wgpu-utils

  8 packages built:

- darwin.moltenvk
- vulkan-loader
- wine64 (wine64Packages.full ,wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
- wine64Packages.unstableFull

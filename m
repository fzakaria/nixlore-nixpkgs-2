From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-tools: enable support for Darwin
Date: Wed, 20 Apr 2022 05:46:59 +0000
Message-ID: <169379.c1103495197@nixpkgs.nixlore.dev>
In-Reply-To: <169379@nixpkgs.nixlore.dev>
References: <169379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169379#issuecomment-1103495197
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169379` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- airshipper
- ajour
- fast-cli
- lapce
- lightly-qt
- puppeteer-cli
- sharedown
- sway-contrib.grimshot
- vimix-gtk-themes
- waybar
- whitesur-gtk-theme

  11 packages failed to build:

- darwin.moltenvk
- libplacebo
- vulkan-loader
- vulkan-tools
- wgpu-utils
- wine64 (wine64Packages.full ,wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
- wine64Packages.unstableFull

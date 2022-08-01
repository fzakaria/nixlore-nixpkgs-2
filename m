From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] libwebp: 1.2.1 -> 1.2.3
Date: Mon, 01 Aug 2022 21:47:58 +0000
Message-ID: <184558.r1057896185@nixpkgs.nixlore.dev>
In-Reply-To: <184558@nixpkgs.nixlore.dev>
References: <184558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184558#pullrequestreview-1057896185
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Again, cherry-picked to master for testing, `freeimage` `gd` `graphicsmagick` `imagemagick` `imlib2` `libjxl` `opencv` `vips` `python3Packages.pillow` `python3Packages.imread` `haskellPackages.webp` build on macos 10.15 & nixos x86_64.  `pkgsMusl` and `pkgsCross.aarch64-multiplatform` variants build. `libwebp` builds on nixos aarch64.

Reviewed-by: risicle <risicle@users.noreply.github.com>

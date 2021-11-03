From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Wed, 03 Nov 2021 21:01:44 +0000
Message-ID: <142602.c960058240@nixpkgs.nixlore.dev>
In-Reply-To: <142602@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-960058240
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running
```
nix build .#pkgsCross.aarch64-multiplatform.git .#pkgsCross.aarch64-multiplatform.i3 .#pkgsCross.aarch64-multiplatform.sway .#pkgsCross.aarch64-multiplatform.dconf .#pkgsCross.aarch64-multiplatform.gdk-pixbuf .#pkgsCross.aarch64-multiplatform.libgudev .#pkgsCross.aarch64-multiplatform.libnotify .#pkgsCross.aarch64-multiplatform.librsvg .#pkgsCross.aarch64-multiplatform.pango .#pkgsCross.aarch64-multiplatform.wayland .#pkgsCross.aarch64-multiplatform.python3Packages.xpybutil .#pkgsCross.aarch64-multiplatform.gi-docgen .#pkgsCross.aarch64-multiplatform.autogen .#pkgsCross.aarch64-multiplatform.help2man .#pkgsCross.aarch64-multiplatform.itstool .#pkgsCross.aarch64-multiplatform.ghostscript .#pkgsCross.aarch64-multiplatform.libapparmor .#pkgsCross.aarch64-multiplatform.pax-utils .#pkgsCross.aarch64-multiplatform.pulseaudio .#pkgsCross.aarch64-multiplatform.xcbutilxrm .#pkgsCross.aarch64-multiplatform.graphviz .#pkgsCross.aarch64-multiplatform.groff .#pkgsCross.aarch64-multiplatform.opensp .#pkgsCross.aarch64-multiplatform.docbook2x .#pkgsCross.aarch64-multiplatform.perlPackages.X11XCB --keep-going
```

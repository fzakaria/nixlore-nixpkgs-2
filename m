From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Wed, 03 Nov 2021 19:26:27 +0000
Message-ID: <142602.c959851700@nixpkgs.nixlore.dev>
In-Reply-To: <142602@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-959851700
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how would i build only the changed packages without using specifying them manually with nixpkgs-review -p 

```
-p git -p i3 -p sway -p dconf -p gdk-pixbuf -p libgudev -p libnotify -p librsvg -p pango -p wayland -p python3Packages.xpybutil -p gi-docgen -p autogen -p help2man -p itstool -p ghostscript -p libapparmor -p pax-utils -p pulseaudio -p xcbutilxrm -p graphviz -p groff -p opensp -p docbook2x -p perlPackages.X11XCB
```

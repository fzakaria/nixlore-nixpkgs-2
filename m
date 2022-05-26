From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl*Packages: Fix all packages
Date: Thu, 26 May 2022 12:59:58 +0000
Message-ID: <174722.c1138550162@nixpkgs.nixlore.dev>
In-Reply-To: <174722@nixpkgs.nixlore.dev>
References: <174722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174722#issuecomment-1138550162
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 174722` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- gcstar

  18 packages failed to build:

- auto-multiple-choice
- gtk-pipe-viewer
- perl532Packages.BoostGeometryUtils
- perl532Packages.CacheKyotoTycoon
- perl532Packages.Furl
- perl532Packages.GooCanvas2
- perl532Packages.GooCanvas2CairoTypes
- perl532Packages.Gtk3
- perl532Packages.Gtk3SimpleList
- perl532Packages.MathClipper
- perl534Packages.BoostGeometryUtils
- perl534Packages.CacheKyotoTycoon
- perl534Packages.Furl
- perl534Packages.GooCanvas2
- perl534Packages.GooCanvas2CairoTypes
- perl534Packages.Gtk3
- perl534Packages.Gtk3SimpleList
- perl534Packages.MathClipper

  12 packages built:

- perl532Packages.CatalystAuthenticationStoreLDAP
- perl532Packages.ExtUtilsCppGuess
- perl532Packages.GlibObjectIntrospection
- perl532Packages.Gnome2Canvas
- perl532Packages.HTTPCookieJar
- perl532Packages.ModuleBuildWithXSpp
- perl534Packages.CatalystAuthenticationStoreLDAP
- perl534Packages.ExtUtilsCppGuess
- perl534Packages.GlibObjectIntrospection
- perl534Packages.Gnome2Canvas
- perl534Packages.HTTPCookieJar
- perl534Packages.ModuleBuildWithXSpp

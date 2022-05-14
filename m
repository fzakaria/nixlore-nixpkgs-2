From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan.arcan: 0.6.1 -> 0.6.1.1
Date: Sat, 14 May 2022 20:38:41 +0000
Message-ID: <173056.rc873072468@nixpkgs.nixlore.dev>
In-Reply-To: <173056.patch.d7251c42aa66@nixpkgs.nixlore.dev>
References: <173056@nixpkgs.nixlore.dev> <173056.patch.d7251c42aa66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173056#discussion_r873072468
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -106,7 +106,6 @@ stdenv.mkDerivation rec {
>      ./000-openal.patch
>      ./001-luajit.patch
>      ./002-libuvc.patch
> -    ./003-freetype.patch

Why removing this?

From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Postman: fix and add libuuid as dependency
Date: Mon, 06 Jul 2020 12:13:59 +0000
Message-ID: <91933.rc450178849@nixpkgs.nixlore.dev>
In-Reply-To: <91933.rc449798097@nixpkgs.nixlore.dev>
References: <91933@nixpkgs.nixlore.dev> <91933.rc449798097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91933#discussion_r450178849
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchurl, makeDesktopItem, wrapGAppsHook
>  , atk, at-spi2-atk, alsaLib, cairo, cups, dbus, expat, gdk-pixbuf, glib, gtk3

I agree!

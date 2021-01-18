From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GnomeExtensions.Switcher: init at master
Date: Mon, 18 Jan 2021 13:23:29 +0000
Message-ID: <98038.rc559563587@nixpkgs.nixlore.dev>
In-Reply-To: <98038.patch.c3d5e82adca9@nixpkgs.nixlore.dev>
References: <98038@nixpkgs.nixlore.dev> <98038.patch.c3d5e82adca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98038#discussion_r559563587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,65 +0,0 @@
> -{ stdenv, fetchFromGitHub, fetchurl, xmlstarlet, makeWrapper, ant, jdk, rsync, javaPackages, libXxf86vm, gsettings-desktop-schemas }:

Please revert this.

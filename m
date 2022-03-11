From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Fri, 11 Mar 2022 16:01:47 +0000
Message-ID: <163582.rc824854184@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.96aad972429b@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.96aad972429b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r824854184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/upower-notify/default.nix b/pkgs/tools/misc/upower-notify/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildGoPackage, fetchgit }:
> +{ lib, buildGoPackage, fetchFromGitHub }:
>  
>  # To use upower-notify, the maintainer suggests adding something like this to your configuration.nix:

Which maintainer?...

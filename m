From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enyo-doom: update license
Date: Fri, 27 Nov 2020 01:21:46 +0000
Message-ID: <101410.rc531300578@nixpkgs.nixlore.dev>
In-Reply-To: <101410.patch.04d3489e35b0@nixpkgs.nixlore.dev>
References: <101410@nixpkgs.nixlore.dev> <101410.patch.04d3489e35b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101410#discussion_r531300578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/enyo-doom/default.nix b/pkgs/games/enyo-doom/default.nix
> @@ -20,7 +20,7 @@ mkDerivation rec {
>    meta = {
>      homepage = "https://gitlab.com/sdcofer70/enyo-doom";
>      description = "Frontend for Doom engines";
> -    license = stdenv.lib.licenses.gpl2;
> +    license = stdenv.lib.licenses.gpl3;

gpl3only or gpl3plus?

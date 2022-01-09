From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 1.0.4
Date: Sun, 09 Jan 2022 06:55:31 +0000
Message-ID: <154051.rc780742257@nixpkgs.nixlore.dev>
In-Reply-To: <154051.rc780719831@nixpkgs.nixlore.dev>
References: <154051@nixpkgs.nixlore.dev> <154051.rc780719831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154051#discussion_r780742257
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
> @@ -23,34 +24,43 @@ in mkDerivation rec {
> [...]
>    '';
>  
>    meta = with lib; {
> -    homepage = "https://multimc.org/";
> +    homepage = "https://polymc.org/";
>      description = "A free, open source launcher for Minecraft";
>      longDescription = ''
>        Allows you to have multiple, separate instances of Minecraft (each with their own mods, texture packs, saves, etc) and helps you manage them and their associated options with a simple interface.

shortened to <80 cols

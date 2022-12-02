From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81Extensions.blackfire: 1.78.1 -> 1.84.0
Date: Fri, 02 Dec 2022 20:26:55 +0000
Message-ID: <202934.rc1038507015@nixpkgs.nixlore.dev>
In-Reply-To: <202934.patch.152d32009174@nixpkgs.nixlore.dev>
References: <202934@nixpkgs.nixlore.dev> <202934.patch.152d32009174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202934#discussion_r1038507015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/php-probe.nix b/pkgs/development/tools/misc/blackfire/php-probe.nix
> @@ -18,52 +18,52 @@ let
> [...]
> -  version = "1.78.1";
> +  version = "1.84.0";
>  
>    hashes = {
>      "x86_64-linux" = {
>        system = "amd64";
> -      sha256 = "Q9VuZewJ/KX2ZL77d3YLsE80B0y3RYg/hE2H14s9An4=";
> +      sha256 = "4tAqe1ev2s4ZwzPptgXuVL4ZXF37ieGyonBxOFMUKTs=";

Next time please don't strip prefixes from sri hashes.

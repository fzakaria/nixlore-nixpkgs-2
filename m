From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipe-it: 6.0.5 -> 6.0.7
Date: Wed, 06 Jul 2022 16:11:56 +0000
Message-ID: <179811.rc915024347@nixpkgs.nixlore.dev>
In-Reply-To: <179811.rc914884580@nixpkgs.nixlore.dev>
References: <179811@nixpkgs.nixlore.dev> <179811.rc914884580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179811#discussion_r915024347
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/snipe-it/default.nix b/pkgs/servers/web-apps/snipe-it/default.nix
> @@ -18,13 +18,13 @@ let
>  
>  in package.override rec {
>    pname = "snipe-it";
> -  version = "6.0.5";
> +  version = "6.0.6";

Ah, thanks for the hint! Updating the PR...

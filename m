From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.0.4 -> 1.0.6
Date: Wed, 04 Oct 2023 20:08:06 +0000
Message-ID: <258794.rc1346402208@nixpkgs.nixlore.dev>
In-Reply-To: <258794.rc1346306158@nixpkgs.nixlore.dev>
References: <258794@nixpkgs.nixlore.dev> <258794.rc1346306158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258794#discussion_r1346402208
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
> @@ -13,7 +13,7 @@ in
>        owner = "goatcorp";
>        repo = "XIVLauncher.Core";
>        inherit rev;
> -      hash = "sha256-HbOo1aCBYnLXI2QZEBSRQNchHD2/fo50M2ZnIXkRn6Y=";
> +      hash = "sha256-nGCaVALgx3wNLgy77dxc7Am3zZjmi10kqSEhZi/WFyA=";

For what it's worth I usually just stick in a gibberish hash, rebuild, then put in whatever it tells me 😅

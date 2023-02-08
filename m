From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_image: 2.0.5 -> 2.6.3
Date: Wed, 08 Feb 2023 13:37:45 +0000
Message-ID: <215200.rc1100153208@nixpkgs.nixlore.dev>
In-Reply-To: <215200.rc1100142559@nixpkgs.nixlore.dev>
References: <215200@nixpkgs.nixlore.dev> <215200.rc1100142559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215200#discussion_r1100153208
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/toppler/default.nix b/pkgs/games/toppler/default.nix
> @@ -10,7 +10,7 @@
>  
>  , SDL2
>  , SDL2_mixer
> -, SDL2_image
> +, SDL2_image_2_0_5

Thanks. Fixed.

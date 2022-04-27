From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm17-ce, graalvm11-ce: 22.0.0.2 -> 22.1.0
Date: Wed, 27 Apr 2022 22:21:16 +0000
Message-ID: <170687.rc860287352@nixpkgs.nixlore.dev>
In-Reply-To: <170687.rc860284048@nixpkgs.nixlore.dev>
References: <170687@nixpkgs.nixlore.dev> <170687.rc860284048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170687#discussion_r860287352
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -12,9 +12,11 @@ let
> [...]
> +    Don't change these values! They will be updated by the update script, see ./update.nix.
>    */
> -  graalvm11-ce-release-version = "22.0.0.2";
> -  graalvm17-ce-release-version = "22.0.0.2";
> +  graalvm11-ce-release-version = "22.1.0";
> +  graalvm17-ce-release-version = "22.1.0";
>    graalvm11-ce-dev-version = "22.2.0-dev-20220415_1945";
>    graalvm17-ce-dev-version = "22.2.0-dev-20220415_1945";

Thanks :)

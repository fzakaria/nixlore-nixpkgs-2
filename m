From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gforth: 0.7.3 -> 0.7.9_20211111
Date: Tue, 08 Feb 2022 01:38:56 +0000
Message-ID: <146234.rc801198924@nixpkgs.nixlore.dev>
In-Reply-To: <146234.rc780725139@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev> <146234.rc780725139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234#discussion_r801198924
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
> @@ -22,8 +43,9 @@ stdenv.mkDerivation {
> [...]
>    meta = {
>      description = "The Forth implementation of the GNU project";
> -    homepage = "https://www.gnu.org/software/gforth/";
> +    homepage = "https://github.com/forthy42/gforth";
>      license = lib.licenses.gpl3;
>      platforms = lib.platforms.all;
>    };
> +

done

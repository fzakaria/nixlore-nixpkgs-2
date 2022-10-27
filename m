From: "razielgn" <razielgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: 1.3.2 -> 1.4.0
Date: Thu, 27 Oct 2022 12:08:56 +0000
Message-ID: <198021.rc1006787587@nixpkgs.nixlore.dev>
In-Reply-To: <198021.rc1006566377@nixpkgs.nixlore.dev>
References: <198021@nixpkgs.nixlore.dev> <198021.rc1006566377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198021#discussion_r1006787587
X-GitHub-Login: razielgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mosh/default.nix b/pkgs/tools/networking/mosh/default.nix
> @@ -4,11 +4,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mosh";
> -  version = "1.3.2";
> +  version = "1.4.0";
>  
>    src = fetchurl {

Ah cool, I had no idea! Thanks for the explanation.

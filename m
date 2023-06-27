From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geogebra: 5-0-745-0 -> 5-0-783-0, geogebra6: 6-0-745-0 -> 6-0-783-0
Date: Tue, 27 Jun 2023 22:10:46 +0000
Message-ID: <238994.rc1244422032@nixpkgs.nixlore.dev>
In-Reply-To: <238994.rc1244176269@nixpkgs.nixlore.dev>
References: <238994@nixpkgs.nixlore.dev> <238994.rc1244176269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238994#discussion_r1244422032
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchurl, jre, makeDesktopItem, makeWrapper, unzip, language ? "en_US" }:
>  let
>    pname = "geogebra";
> -  version = "5-0-745-0";
> +  version = "5-0-783-0";

Thanks, I updated the pull request accordingly.

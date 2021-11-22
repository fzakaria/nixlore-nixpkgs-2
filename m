From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordic: install the kde related themes
Date: Mon, 22 Nov 2021 13:20:46 +0000
Message-ID: <146997.rc754271341@nixpkgs.nixlore.dev>
In-Reply-To: <146997.patch.ddc86424766e@nixpkgs.nixlore.dev>
References: <146997@nixpkgs.nixlore.dev> <146997.patch.ddc86424766e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146997#discussion_r754271341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
> @@ -2,7 +2,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "nordic";
> -  version = "unstable-2021-11-19";
> +  version = "2.1.0";

Shouldn't that change the revs below?

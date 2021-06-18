From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.tls: 0.13.1 -> 0.13.2
Date: Fri, 18 Jun 2021 07:03:54 +0000
Message-ID: <125882.rc654190628@nixpkgs.nixlore.dev>
In-Reply-To: <125882.rc654187310@nixpkgs.nixlore.dev>
References: <125882@nixpkgs.nixlore.dev> <125882.rc654187310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125882#discussion_r654190628
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tls/default.nix b/pkgs/development/ocaml-modules/tls/default.nix
> @@ -1,15 +1,17 @@
> [...]
>  
>  buildDunePackage rec {
>    pname = "tls";
> -  version = "0.13.1";
> +  version = "0.13.2";
>  
> -  src = fetchurl {
> -    url = "https://github.com/mirleft/ocaml-tls/releases/download/v${version}/tls-v${version}.tbz";

Done

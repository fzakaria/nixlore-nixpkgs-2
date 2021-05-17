From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradm: 3.1-202012071814 -> 3.1-202102241600
Date: Mon, 17 May 2021 00:26:11 +0000
Message-ID: <123302.rc633162010@nixpkgs.nixlore.dev>
In-Reply-To: <123302.rc633161061@nixpkgs.nixlore.dev>
References: <123302@nixpkgs.nixlore.dev> <123302.rc633161061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123302#discussion_r633162010
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gradm/default.nix b/pkgs/os-specific/linux/gradm/default.nix
> @@ -5,11 +5,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gradm";
> -  version = "3.1-202012071814";
> +  version = "3.1-202102241600";
>  
>    src  = fetchurl {
>      url    = "http://grsecurity.net/stable/${pname}-${version}.tar.gz";

Updated.

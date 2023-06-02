From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpexs: 15.0.0 -> 18.4.1
Date: Fri, 02 Jun 2023 17:51:56 +0000
Message-ID: <233482.rc1214655611@nixpkgs.nixlore.dev>
In-Reply-To: <233482.rc1214611883@nixpkgs.nixlore.dev>
References: <233482@nixpkgs.nixlore.dev> <233482.rc1214611883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233482#discussion_r1214655611
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jpexs/default.nix b/pkgs/development/tools/jpexs/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "jpexs";
> -  version = "15.0.0";
> +  version = "18.4.1";
>  
>    src = fetchzip {
>      url = "${meta.homepage}/releases/download/version${version}/ffdec_${version}.zip";

Okay, done!

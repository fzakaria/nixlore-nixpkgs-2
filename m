From: "LeUlukai" <LeUlukai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] super-productivity: 7.6.0 -> 7.9.1
Date: Wed, 29 Dec 2021 20:44:54 +0000
Message-ID: <148162.rc776488400@nixpkgs.nixlore.dev>
In-Reply-To: <148162.rc760390268@nixpkgs.nixlore.dev>
References: <148162@nixpkgs.nixlore.dev> <148162.rc760390268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148162#discussion_r776488400
X-GitHub-Login: LeUlukai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/super-productivity/default.nix b/pkgs/applications/office/super-productivity/default.nix
> @@ -1,15 +1,15 @@
> -{ stdenv , lib , fetchurl , appimageTools , makeWrapper , electron_11 }:
> +{ stdenv , lib , fetchurl , appimageTools , makeWrapper , electron_12 }:
>  
>  let
> -  electron = electron_11;
> +  electron = electron_12;

Done :-)

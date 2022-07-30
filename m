From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grpc: 1.47.0 -> 1.48.0
Date: Sat, 30 Jul 2022 12:35:03 +0000
Message-ID: <182157.rc933800695@nixpkgs.nixlore.dev>
In-Reply-To: <182157.rc925253918@nixpkgs.nixlore.dev>
References: <182157@nixpkgs.nixlore.dev> <182157.rc925253918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182157#discussion_r933800695
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -20,15 +20,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "grpc";
> -  version = "1.47.0"; # N.B: if you change this, please update:
> +  version = "1.48.0"; # N.B: if you change this, please update:

updated. Thanks!

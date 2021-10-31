From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: 1.7.0 -> 1.7.8
Date: Sun, 31 Oct 2021 21:37:23 +0000
Message-ID: <143176.rc739879499@nixpkgs.nixlore.dev>
In-Reply-To: <143176.rc737765566@nixpkgs.nixlore.dev>
References: <143176@nixpkgs.nixlore.dev> <143176.rc737765566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143176#discussion_r739879499
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
> @@ -1,16 +1,16 @@
>  { fetchFromGitHub, gperf, openssl, readline, zlib, cmake, lib, stdenv }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.7.0";
> +  version = "1.7.8";
>    pname = "tdlib";

Somebody would need to open a new PR for this

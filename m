From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libogg: 1.3.4 -> 1.3.5
Date: Wed, 15 Sep 2021 08:56:49 +0000
Message-ID: <137973.rc708983545@nixpkgs.nixlore.dev>
In-Reply-To: <137973.rc708970551@nixpkgs.nixlore.dev>
References: <137973@nixpkgs.nixlore.dev> <137973.rc708970551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137973#discussion_r708983545
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libogg/default.nix b/pkgs/development/libraries/libogg/default.nix
> @@ -1,23 +1,15 @@
>  { lib, stdenv, fetchurl, fetchpatch }:
>  
>  stdenv.mkDerivation rec {
> -  name = "libogg-1.3.4";
> +  name = "libogg-1.3.5";

Sounds good. Done.

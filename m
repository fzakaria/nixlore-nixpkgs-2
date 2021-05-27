From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphviz: 2.42.2 -> 2.47.2
Date: Thu, 27 May 2021 22:06:01 +0000
Message-ID: <123108.rc641001550@nixpkgs.nixlore.dev>
In-Reply-To: <123108.rc633721073@nixpkgs.nixlore.dev>
References: <123108@nixpkgs.nixlore.dev> <123108.rc633721073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123108#discussion_r641001550
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/graphviz/base.nix b/pkgs/tools/graphics/graphviz/base.nix
> @@ -2,7 +2,7 @@
>  
>  { lib, stdenv, fetchFromGitLab, autoreconfHook, pkg-config, cairo, expat, flex
>  , fontconfig, gd, gettext, gts, libdevil, libjpeg, libpng, libtool, pango
> -, bison, fetchpatch, xorg ? null, ApplicationServices }:
> +, bison, fetchpatch, xorg ? null, ApplicationServices, python3 }:

Done.

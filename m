From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knightos-scas: 0.4.6 -> 0.5.3, knightos-z80e: 0.5.0 -> 0.5.2
Date: Fri, 16 Oct 2020 18:37:38 +0000
Message-ID: <99272.rc506657020@nixpkgs.nixlore.dev>
In-Reply-To: <99272.patch.fbc7ad52fb69@nixpkgs.nixlore.dev>
References: <99272@nixpkgs.nixlore.dev> <99272.patch.fbc7ad52fb69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99272#discussion_r506657020
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/scas/default.nix b/pkgs/development/tools/knightos/scas/default.nix
> @@ -4,13 +4,13 @@
>  stdenv.mkDerivation rec {
>    pname = "scas";
>  
> -  version = "0.4.6";

I wonder if it might be better to wait until 1.0.0 is out. In the meanwhile, there also seems to be 0.5.0.

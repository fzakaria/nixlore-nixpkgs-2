From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libisl: Make derivations generic, add 0.24
Date: Sat, 20 Nov 2021 09:02:58 +0000
Message-ID: <146693.rc753653621@nixpkgs.nixlore.dev>
In-Reply-To: <146693.rc753622306@nixpkgs.nixlore.dev>
References: <146693@nixpkgs.nixlore.dev> <146693.rc753622306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146693#discussion_r753653621
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/isl/0.17.1.nix b/pkgs/development/libraries/isl/0.17.1.nix
> @@ -1,24 +1,11 @@
>  { lib, stdenv, fetchurl, gmp }:

whoops, that slipped. Thanks!

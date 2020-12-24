From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: 14.0.2 -> 15.0.1
Date: Thu, 24 Dec 2020 23:19:14 +0000
Message-ID: <107547.rc548761885@nixpkgs.nixlore.dev>
In-Reply-To: <107547.rc548752151@nixpkgs.nixlore.dev>
References: <107547@nixpkgs.nixlore.dev> <107547.rc548752151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107547#discussion_r548761885
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/14.nix b/pkgs/development/compilers/openjdk/14.nix
> @@ -0,0 +1,157 @@
> +{ stdenv, lib, fetchurl, bash, pkgconfig, autoconf, cpio, file, which, unzip

fixed

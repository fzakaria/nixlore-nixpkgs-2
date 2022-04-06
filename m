From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koules: init at 1.4
Date: Wed, 06 Apr 2022 12:26:18 +0000
Message-ID: <108990.rc843884051@nixpkgs.nixlore.dev>
In-Reply-To: <108990.rc609859245@nixpkgs.nixlore.dev>
References: <108990@nixpkgs.nixlore.dev> <108990.rc609859245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108990#discussion_r843884051
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/koules/default.nix b/pkgs/games/koules/default.nix
> @@ -0,0 +1,65 @@
> +{ stdenv, lib, fetchurl, fetchzip, makeDesktopItem, imake, gccmakedep, libX11, libXext, installShellFiles }:

Good idea, did so in incoming force-push

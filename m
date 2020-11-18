From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ndiswrapper: 1.62-pre -> 1.63
Date: Wed, 18 Nov 2020 10:00:36 +0000
Message-ID: <103124.rc525957967@nixpkgs.nixlore.dev>
In-Reply-To: <103124.rc525432808@nixpkgs.nixlore.dev>
References: <103124@nixpkgs.nixlore.dev> <103124.rc525432808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103124#discussion_r525957967
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ndiswrapper/default.nix b/pkgs/os-specific/linux/ndiswrapper/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub, kernel, perl, kmod, libelf }:
>  let
> -  version = "1.62-pre";
> +  version = "1.63";

Changed to use SourceForge.

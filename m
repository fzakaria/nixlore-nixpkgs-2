From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Sun, 17 Jul 2022 17:55:41 +0000
Message-ID: <181821.rc922875609@nixpkgs.nixlore.dev>
In-Reply-To: <181821.rc922874956@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.rc922874956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r922875609
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchFromGitHub, meson, ninja, python3Packages }:
>  
>  stdenv.mkDerivation rec {
> -  version = "unstable-2019-10-09";
> +  version = "unstable-2022-02-19";
>    pname = "boxfort";

Oh, boxfort got version numbers? I didn't notice.

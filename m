From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.15.2 -> 1.17.5
Date: Tue, 07 Nov 2023 00:21:24 +0000
Message-ID: <254708.rc1384198002@nixpkgs.nixlore.dev>
In-Reply-To: <254708.patch.d9093ca5daba@nixpkgs.nixlore.dev>
References: <254708@nixpkgs.nixlore.dev> <254708.patch.d9093ca5daba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254708#discussion_r1384198002
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libheif/default.nix b/pkgs/development/libraries/libheif/default.nix
> @@ -22,20 +23,20 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libheif";
> -  version = "1.15.2";
> +  version = "1.17.1";

1.17.3 is now out

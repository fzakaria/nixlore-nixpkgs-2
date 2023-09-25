From: "screendriver" <screendriver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: 18.17.1 -> 18.18.0
Date: Mon, 25 Sep 2023 10:05:55 +0000
Message-ID: <257236.rc1335673961@nixpkgs.nixlore.dev>
In-Reply-To: <257236.rc1335666930@nixpkgs.nixlore.dev>
References: <257236@nixpkgs.nixlore.dev> <257236.rc1335666930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257236#discussion_r1335673961
X-GitHub-Login: screendriver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
> @@ -8,7 +8,7 @@ let
>  in
>  buildNodejs {
>    inherit enableNpm;
> -  version = "18.17.1";
> +  version = "18.18.0";
>    sha256 = "sha256-8hXPA9DwDwesC2dMaBn4BMFULhbxUtoEmAAirsz15lo=";

True. Thanks for the hint 👍

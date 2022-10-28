From: "wakira" <wakira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livedl: build using go 1.19
Date: Fri, 28 Oct 2022 12:30:16 +0000
Message-ID: <197888.rc1008011240@nixpkgs.nixlore.dev>
In-Reply-To: <197888.rc1007697652@nixpkgs.nixlore.dev>
References: <197888@nixpkgs.nixlore.dev> <197888.rc1007697652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197888#discussion_r1008011240
X-GitHub-Login: wakira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/livedl/default.nix b/pkgs/tools/misc/livedl/default.nix
> @@ -13,13 +13,20 @@ buildGoModule rec {
>  
>    sourceRoot = "source/src";

fixed

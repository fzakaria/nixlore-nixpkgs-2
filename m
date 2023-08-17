From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: 22.01 -> 23.01
Date: Thu, 17 Aug 2023 15:12:11 +0000
Message-ID: <249665.rc1297368719@nixpkgs.nixlore.dev>
In-Reply-To: <249665.rc1296946661@nixpkgs.nixlore.dev>
References: <249665@nixpkgs.nixlore.dev> <249665.rc1296946661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249665#discussion_r1297368719
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -110,18 +108,18 @@ stdenv.mkDerivation rec {
>      };
>    };
>  
> -  meta = with lib; {

common is completely irrelevant to improving code quality. and no committer has complained about this change in the past.

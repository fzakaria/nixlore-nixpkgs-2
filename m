From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: 22.01 -> 23.01
Date: Thu, 17 Aug 2023 15:15:37 +0000
Message-ID: <249665.rc1297373047@nixpkgs.nixlore.dev>
In-Reply-To: <249665.rc1296946661@nixpkgs.nixlore.dev>
References: <249665@nixpkgs.nixlore.dev> <249665.rc1296946661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249665#discussion_r1297373047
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

Honestly, every reviewer seems to have their own ideas of what is acceptable, so I'm not interested on bikeshedding a cosmetic change. If you have feedback on the actual build process etc I'll discuss that.

From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mc: help with discoverability
Date: Fri, 21 Oct 2022 21:19:09 +0000
Message-ID: <189474.rc1002193262@nixpkgs.nixlore.dev>
In-Reply-To: <189474.rc962122037@nixpkgs.nixlore.dev>
References: <189474@nixpkgs.nixlore.dev> <189474.rc962122037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189474#discussion_r1002193262
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/mc/default.nix b/pkgs/applications/file-managers/mc/default.nix
> @@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
>   '';
>  
>    meta = with lib; {
> -    description = "File Manager and User Shell for the GNU Project";
> +    description = "File Manager and User Shell for the GNU Project - midnight-commander";

Up 😇 that would be a welcome improvement

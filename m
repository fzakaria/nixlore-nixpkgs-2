From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Sun, 07 Feb 2021 19:11:15 +0000
Message-ID: <108750.rc571672607@nixpkgs.nixlore.dev>
In-Reply-To: <108750.rc553807708@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.rc553807708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r571672607
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -79,7 +68,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    meta = with stdenv.lib; {
> -    description = "An orthodox file manager";
> +    description = "Linux port of FAR Manager v2 (http://farmanager.com/)";

Okay.

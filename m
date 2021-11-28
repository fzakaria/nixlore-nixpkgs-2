From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Arcan updates
Date: Sun, 28 Nov 2021 02:10:57 +0000
Message-ID: <147507.rc757832553@nixpkgs.nixlore.dev>
In-Reply-To: <147507.patch.3234331b2057@nixpkgs.nixlore.dev>
References: <147507@nixpkgs.nixlore.dev> <147507.patch.3234331b2057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147507#discussion_r757832553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/pipeworld/default.nix b/pkgs/desktops/arcan/pipeworld/default.nix
> @@ -5,13 +5,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "pipeworld";
> -  version = "0.pre+unstable=2021-08-01";
> +  version = "0.pre+date=2021-11-26";

Can we please wait until the rfc is done to change the version formats?

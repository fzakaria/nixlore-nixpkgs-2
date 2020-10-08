From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: 0.7.1 -> 0.8.0
Date: Thu, 08 Oct 2020 18:04:07 +0000
Message-ID: <99999.rc501913221@nixpkgs.nixlore.dev>
In-Reply-To: <99999.patch.b52ed6a1fe3d@nixpkgs.nixlore.dev>
References: <99999@nixpkgs.nixlore.dev> <99999.patch.b52ed6a1fe3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99999#discussion_r501913221
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/routinator/default.nix b/pkgs/servers/routinator/default.nix
> @@ -2,16 +2,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "routinator";
> -  version = "0.7.1";
> +  version = "0.8.0-rc1";

Can we wait for a proper release?

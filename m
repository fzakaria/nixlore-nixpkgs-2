From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 21.2.3 -> 21.2.4
Date: Mon, 01 Nov 2021 16:53:41 +0000
Message-ID: <144139.rc740369891@nixpkgs.nixlore.dev>
In-Reply-To: <144139.patch.edfa1714bb21@nixpkgs.nixlore.dev>
References: <144139@nixpkgs.nixlore.dev> <144139.patch.edfa1714bb21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144139#discussion_r740369891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
> @@ -18,13 +18,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "dbeaver";
> -  version = "21.2.3"; # When updating also update fetchedMavenDeps.sha256
> +  version = "21.2.4"; # When updating also update fetchedMavenDeps.sha256

Please see the comment

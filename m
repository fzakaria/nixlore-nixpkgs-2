From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freecad: 0.18.4 -> unstable-2020-09-25
Date: Sat, 26 Sep 2020 11:51:16 +0000
Message-ID: <98845.rc495449167@nixpkgs.nixlore.dev>
In-Reply-To: <98845.rc495446452@nixpkgs.nixlore.dev>
References: <98845@nixpkgs.nixlore.dev> <98845.rc495446452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98845#discussion_r495449167
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -9,13 +9,13 @@ let
>    pythonPackages = python3Packages;
>  in mkDerivation rec {
>    pname = "freecad";
> -  version = "0.18.4";
> +  version = "unstable-2020-09-25";

Done.

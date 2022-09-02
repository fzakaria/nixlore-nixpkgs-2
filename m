From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.napari-npe2: 0.5.1 -> 0.6.1
Date: Fri, 02 Sep 2022 15:19:23 +0000
Message-ID: <187585.rc961791537@nixpkgs.nixlore.dev>
In-Reply-To: <187585.rc956719529@nixpkgs.nixlore.dev>
References: <187585@nixpkgs.nixlore.dev> <187585.rc956719529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187585#discussion_r961791537
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari-npe2/default.nix b/pkgs/development/python-modules/napari-npe2/default.nix
> @@ -13,11 +13,14 @@
>  , rich
>  , setuptools-scm
>  , typer
> +, build
> +, rich

Oh that is obvious, sorry for that

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.moku: init at 2.3
Date: Mon, 09 May 2022 10:03:50 +0000
Message-ID: <172149.rc867846993@nixpkgs.nixlore.dev>
In-Reply-To: <172149.patch.67d8bc339feb@nixpkgs.nixlore.dev>
References: <172149@nixpkgs.nixlore.dev> <172149.patch.67d8bc339feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172149#discussion_r867846993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moku/default.nix b/pkgs/development/python-modules/moku/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  /*
> +
> +  Pypi's webpage <https://pypi.org/project/moku/> lists
> +  https://github.com/liquidinstruments/moku/archive/${version}.tar.gz as the
> +  download link, but that repository doesn't exist from some reason :/. When
> +  packaging this, I didn't found any mention of a git repo of the sources.
> +
> +  */

Maybe this https://github.com/liquidinstruments/pymoku ?

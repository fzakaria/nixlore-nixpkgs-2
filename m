From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: init at 8.0.0
Date: Fri, 15 Jul 2022 02:16:39 +0000
Message-ID: <179990.rc921748065@nixpkgs.nixlore.dev>
In-Reply-To: <179990.rc918955648@nixpkgs.nixlore.dev>
References: <179990@nixpkgs.nixlore.dev> <179990.rc918955648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179990#discussion_r921748065
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame_sdl2/default.nix b/pkgs/development/python-modules/pygame_sdl2/default.nix
> @@ -4,12 +4,12 @@
>  buildPythonPackage rec {
>    pname = "pygame_sdl2";
>    version = "2.1.0";
> -  renpy_version = "7.2.0";
> +  renpy_version = "8.0.0";
>    name = "${pname}-${version}-${renpy_version}";

Done.

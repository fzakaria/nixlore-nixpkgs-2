From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: init at 8.0.0
Date: Tue, 12 Jul 2022 10:18:09 +0000
Message-ID: <179990.rc918800045@nixpkgs.nixlore.dev>
In-Reply-To: <179990.rc916392391@nixpkgs.nixlore.dev>
References: <179990@nixpkgs.nixlore.dev> <179990.rc916392391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179990#discussion_r918800045
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame_sdl2/default.nix b/pkgs/development/python-modules/pygame_sdl2/default.nix
> @@ -4,12 +4,12 @@
> [...]
> -  renpy_version = "7.2.0";
> +  renpy_version = "8.0.0";
>    name = "${pname}-${version}-${renpy_version}";
>  
>    src = fetchurl {
>      url = "https://www.renpy.org/dl/${renpy_version}/pygame_sdl2-${version}-for-renpy-${renpy_version}.tar.gz";
> -    sha256 = "1amgsb6mm8ssf7vdcs5dr8rlxrgyhh29m4i573z1cw61ynd7vgcw";
> +    sha256 = "0majf64pdfba5byjlv41pgsdmwvy09hw3m7143jz3kc1wjd2gaw8";

Sure.

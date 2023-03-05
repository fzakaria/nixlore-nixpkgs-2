From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.Nuitka: 1.1.5 -> 1.4.8
Date: Sun, 05 Mar 2023 22:08:08 +0000
Message-ID: <219723.rc1125742981@nixpkgs.nixlore.dev>
In-Reply-To: <219723.rc1125741616@nixpkgs.nixlore.dev>
References: <219723@nixpkgs.nixlore.dev> <219723.rc1125741616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219723#discussion_r1125742981
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
> @@ -10,15 +10,15 @@
>  }:
>  
>  buildPythonPackage rec {
> -  version = "1.1.5";
> +  version = "1.4.8";
>    pname = "Nuitka";
>  
>    # Latest version is not yet on PyPi

Done, nice spot

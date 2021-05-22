From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: 1.0.4 -> 2.0.0
Date: Sat, 22 May 2021 16:35:49 +0000
Message-ID: <124043.rc637423983@nixpkgs.nixlore.dev>
In-Reply-To: <124043.patch.1d1efe54cfc1@nixpkgs.nixlore.dev>
References: <124043@nixpkgs.nixlore.dev> <124043.patch.1d1efe54cfc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124043#discussion_r637423983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "staticjinja";
> -  version = "1.0.4";
> +  version = "2.0.0";
>    format = "pyproject";
>  
>    disabled = isPy27; # 0.4.0 drops python2 support

```suggestion
```
no longer needed

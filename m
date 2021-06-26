From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.loguru: 0.5.3 -> unstable-2021-03-19
Date: Sat, 26 Jun 2021 16:36:16 +0000
Message-ID: <128135.rc659190375@nixpkgs.nixlore.dev>
In-Reply-To: <128135.patch.b47129ff907d@nixpkgs.nixlore.dev>
References: <128135@nixpkgs.nixlore.dev> <128135.patch.b47129ff907d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128135#discussion_r659190375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loguru/default.nix b/pkgs/development/python-modules/loguru/default.nix
> @@ -1,7 +1,7 @@
>  { lib
>  , stdenv
>  , buildPythonPackage
> -, fetchPypi
> +, fetchFromGitHub
>  , fetchpatch

```suggestion
```

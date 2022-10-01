From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Sat, 01 Oct 2022 00:09:01 +0000
Message-ID: <193783.rc985008832@nixpkgs.nixlore.dev>
In-Reply-To: <193783.patch.09a033a6af2f@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev> <193783.patch.09a033a6af2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#discussion_r985008832
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-arango/default.nix b/pkgs/development/python-modules/python-arango/default.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pythonOlder
> +, pyjwt
> +, requests
> +, requests-toolbelt
> +, setuptools

```suggestion
```

Related with `format` recommendation

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.requests-hawk: init at 1.0.1
Date: Sat, 26 Sep 2020 19:20:34 +0000
Message-ID: <98881.rc495487056@nixpkgs.nixlore.dev>
In-Reply-To: <98881.patch.6919039d750c@nixpkgs.nixlore.dev>
References: <98881@nixpkgs.nixlore.dev> <98881.patch.6919039d750c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98881#discussion_r495487056
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-hawk/default.nix b/pkgs/development/python-modules/requests-hawk/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi, python, mohawk, requests }:
> +
> +with lib;

only used in meta
```suggestion

```

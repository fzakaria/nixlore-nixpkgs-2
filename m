From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Fri, 19 Feb 2021 08:22:36 +0000
Message-ID: <113406.rc579004823@nixpkgs.nixlore.dev>
In-Reply-To: <113406.rc577885927@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev> <113406.rc577885927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#discussion_r579004823
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
> @@ -1,10 +1,9 @@
> -{ lib, buildPythonPackage, fetchPypi, pythonOlder, isPy27
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder, isPy3k
>  , decorator
>  , http-parser
>  , importlib-metadata
>  , python

Thanks

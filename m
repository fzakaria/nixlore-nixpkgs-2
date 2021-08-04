From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simplisafe-python: 11.0.2 -> 11.0.3
Date: Wed, 04 Aug 2021 10:26:31 +0000
Message-ID: <132590.rc682489257@nixpkgs.nixlore.dev>
In-Reply-To: <132590.patch.711fbaa0b0de@nixpkgs.nixlore.dev>
References: <132590@nixpkgs.nixlore.dev> <132590.patch.711fbaa0b0de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132590#discussion_r682489257
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplisafe-python/default.nix b/pkgs/development/python-modules/simplisafe-python/default.nix
> @@ -6,24 +6,25 @@
> [...]
> -  version = "11.0.2";
> +  version = "11.0.3";
>    format = "pyproject";
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
> -    owner = "bachya";
> +    owner = "bachya";s

eval error

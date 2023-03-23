From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pontos: 23.3.5 -> 23.3.6
Date: Thu, 23 Mar 2023 19:14:59 +0000
Message-ID: <222587.rc1146707501@nixpkgs.nixlore.dev>
In-Reply-To: <222587.rc1145695941@nixpkgs.nixlore.dev>
References: <222587@nixpkgs.nixlore.dev> <222587.rc1145695941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222587#discussion_r1146707501
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pontos/default.nix b/pkgs/development/python-modules/pontos/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pontos";
> -  version = "23.3.5";
> +  version = "23.3.6";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

Thanks for the hint.

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pylast: 5.1.0 -> 5.2.0
Date: Wed, 07 Jun 2023 07:33:22 +0000
Message-ID: <236348.rc1221052905@nixpkgs.nixlore.dev>
In-Reply-To: <236348.rc1220729777@nixpkgs.nixlore.dev>
References: <236348@nixpkgs.nixlore.dev> <236348.rc1220729777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236348#discussion_r1221052905
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylast/default.nix b/pkgs/development/python-modules/pylast/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pylast";
> -  version = "5.1.0";
> +  version = "5.2.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

Thanks, updated.

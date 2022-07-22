From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.python-manilaclient: 3.4.0 -> 4.0.0
Date: Fri, 22 Jul 2022 09:25:13 +0000
Message-ID: <182438.rc927468345@nixpkgs.nixlore.dev>
In-Reply-To: <182438.patch.0b80608943df@nixpkgs.nixlore.dev>
References: <182438@nixpkgs.nixlore.dev> <182438.patch.0b80608943df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182438#discussion_r927468345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-manilaclient/default.nix b/pkgs/development/python-modules/python-manilaclient/default.nix
> @@ -23,14 +23,14 @@
>  
>  buildPythonApplication rec {
>    pname = "python-manilaclient";
> -  version = "3.4.0";
> +  version = "4.0.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

```suggestion
```

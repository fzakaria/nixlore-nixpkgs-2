From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-rust: 0.11.3 -> 0.11.4
Date: Fri, 06 Nov 2020 05:54:14 +0000
Message-ID: <102960.rc518537843@nixpkgs.nixlore.dev>
In-Reply-To: <102960.rc518417365@nixpkgs.nixlore.dev>
References: <102960@nixpkgs.nixlore.dev> <102960.rc518417365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102960#discussion_r518537843
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
> @@ -9,11 +9,11 @@
>  
>  buildPythonPackage rec {
>    pname = "setuptools-rust";
> -  version = "0.11.3";
> +  version = "0.11.4";

Good catch! Fixed.

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.krb5: init at 0.4.1, python310Packages.k5test: 0.10.1 -> 0.10.3
Date: Sat, 17 Jun 2023 07:37:11 +0000
Message-ID: <202430.rc1232986833@nixpkgs.nixlore.dev>
In-Reply-To: <202430.patch.0d3acf14c099@nixpkgs.nixlore.dev>
References: <202430@nixpkgs.nixlore.dev> <202430.patch.0d3acf14c099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202430#discussion_r1232986833
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/k5test/default.nix b/pkgs/development/python-modules/k5test/default.nix
> @@ -11,13 +11,14 @@
>  
>  buildPythonPackage rec {
>    pname = "k5test";
> -  version = "0.10.1";
> +  version = "0.10.3";

0.10.3 is already on master

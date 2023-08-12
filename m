From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Sat, 12 Aug 2023 19:17:56 +0000
Message-ID: <245509.rc1292449764@nixpkgs.nixlore.dev>
In-Reply-To: <245509.rc1292409863@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.rc1292409863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1292449764
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
> @@ -15,14 +15,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pip";
> -  version = "23.0.1";
> +  version = "23.2.1";

> Of course, I added a commit that should do this. I'm not sure how long this whole thing will take to finish, however.

Sure. No rush about it :). Thanks for all your work!

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mautrix-facebook:_0.3.3_=E2=86=92_0.4.0?=
Date: Sun, 10 Apr 2022 18:35:22 +0000
Message-ID: <168145.rc846825140@nixpkgs.nixlore.dev>
In-Reply-To: <168145.patch.9d78cedd4dad@nixpkgs.nixlore.dev>
References: <168145@nixpkgs.nixlore.dev> <168145.patch.9d78cedd4dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168145#discussion_r846825140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
> @@ -4,11 +4,11 @@
>  
>  buildPythonPackage rec {
>    pname = "mautrix";
> -  version = "0.14.10";
> +  version = "0.15.6";

Isn't this update breaking and requires all other mautrix things to be updated at the same time?

From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: add updateScript and update versions
Date: Thu, 08 Apr 2021 23:56:45 +0000
Message-ID: <118831.rc610213329@nixpkgs.nixlore.dev>
In-Reply-To: <118831.patch.cbf73f0803ea@nixpkgs.nixlore.dev>
References: <118831@nixpkgs.nixlore.dev> <118831.patch.cbf73f0803ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118831#discussion_r610213329
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/R21.nix b/pkgs/development/interpreters/erlang/R21.nix
> @@ -1,6 +1,6 @@
>  { mkDerivation }:
>  
>  mkDerivation {
> -  version = "21.3.8.21";
> -  sha256 = "sha256-zQCs2hOA66jxAaxl/B42EKCejAktIav2rpVQCNyKCh4=";
> +  version = "21.3.8.22";

This builds and works as expected for me on NixOS.

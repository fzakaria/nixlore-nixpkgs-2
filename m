From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2021-11-25
Date: Fri, 26 Nov 2021 00:19:39 +0000
Message-ID: <147426.rc757166040@nixpkgs.nixlore.dev>
In-Reply-To: <147426.rc757155297@nixpkgs.nixlore.dev>
References: <147426@nixpkgs.nixlore.dev> <147426.rc757155297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147426#discussion_r757166040
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frozendict/default.nix b/pkgs/development/python-modules/frozendict/default.nix
> @@ -8,14 +8,14 @@
>  
>  buildPythonPackage rec {
>    pname = "frozendict";
> -  version = "2.0.7";  # 2.0.6 breaks canonicaljson
> +  version = "2.1.0";  # 2.0.6 breaks canonicaljson

yea

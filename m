From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.angr: 9.2.68 -> 9.2.69
Date: Fri, 22 Sep 2023 10:20:06 +0000
Message-ID: <256195.rc1334189635@nixpkgs.nixlore.dev>
In-Reply-To: <256195.rc1330840178@nixpkgs.nixlore.dev>
References: <256195@nixpkgs.nixlore.dev> <256195.rc1330840178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256195#discussion_r1334189635
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
> @@ -38,7 +38,7 @@ buildPythonPackage rec {
>      owner = "angr";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-qJrVAofIhoYS9dA/ipLh6Xuyt2b+trDRE/yq8tV9arI=";
> +    hash = "sha256-6NDNGcKiBKKzkzXx/gnSyO/dCHD4VrcClGCMndwxF9Q=";

You are right. Thanks for checking.

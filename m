From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 1.15.2 -> 1.15.3
Date: Sat, 23 Jan 2021 18:53:36 +0000
Message-ID: <110609.rc563186260@nixpkgs.nixlore.dev>
In-Reply-To: <110609.rc563185189@nixpkgs.nixlore.dev>
References: <110609@nixpkgs.nixlore.dev> <110609.rc563185189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110609#discussion_r563186260
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
> @@ -11,11 +11,11 @@ let
> [...]
>    pname = "esphome";
> -  version = "1.15.2";
> +  version = "1.15.3";
>  
>    src = python.pkgs.fetchPypi {
>      inherit pname version;
> -    sha256 = "1wnmgn0q4n2vp2cdwsc36acsy7c7w5vyxdglii3432mr5drrgcsx";
> +    sha256 = "a75b53e76fb8b4b394eca18fe74f622ca740bc13b7cbc02e6af5f50126b7aa0b";

because long one is also published on PyPI: https://pypi.org/project/esphome/1.15.3/#copy-hash-modal-50b8dc54-eacf-4cd2-90e6-4875d114b8c6

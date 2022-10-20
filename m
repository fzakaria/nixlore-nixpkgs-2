From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker: 0.15.3 -> 0.15.5
Date: Thu, 20 Oct 2022 02:42:09 +0000
Message-ID: <196616.rc1000089816@nixpkgs.nixlore.dev>
In-Reply-To: <196616.rc998862564@nixpkgs.nixlore.dev>
References: <196616@nixpkgs.nixlore.dev> <196616.rc998862564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196616#discussion_r1000089816
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
> @@ -1,8 +1,8 @@
>  { lib, fetchFromGitHub }:
>  let
> -  version = "0.15.3";
> -  srcSha256 = "sha256-HOOH3H2SXLcT2oW/xL80TO+ZSI+Haulnznpb4hlCQow=";
> -  yarnSha256 = "sha256-x9g0vSoexfknqLejgcNIigmkFnqYsmhcQNTOStcj68o=";
> +  version = "0.15.5";
> +  srcSha256 = "sha256-yaA2PKw4xuqd8vGXh/GhcJJHw4mJ1z97tWJTREE14ow=";
> +  yarnSha256 = "sha256-1jpb4gblmknl81f6iclqg8ba82ca931q38xpm0kzki8y5ayk9n67";

thanks. I've resolved it.

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Fri, 06 Oct 2023 07:35:07 +0000
Message-ID: <259068.rc1348353438@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1347714261@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1347714261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1348353438
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorrt/extension.nix b/pkgs/development/libraries/science/math/tensorrt/extension.nix
> @@ -38,13 +38,13 @@ final: prev: let
> [...]
> +    "8.6.1" = [
>        rec {
> -        fileVersionCuda = "11.8";
> -        fullVersion = "8.6.0.12";
> -        sha256 = "sha256-wXMqEJPFerefoLaH8GG+Np5EnJwXeStmDzZj7Nj6e2M=";
> +        fileVersionCuda = "12.0";
> +        fullVersion = "8.6.1.6";
> +        sha256 = "0f8157a5fc5329943b338b893591373350afa90ca81239cdadd7580cd1eba254";

Done !

From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: 2.3.0 -> 2.4.0
Date: Fri, 02 Jun 2023 06:27:37 +0000
Message-ID: <235249.rc1213974560@nixpkgs.nixlore.dev>
In-Reply-To: <235249.rc1212321855@nixpkgs.nixlore.dev>
References: <235249@nixpkgs.nixlore.dev> <235249.rc1212321855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235249#discussion_r1213974560
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fastddsgen/default.nix b/pkgs/development/tools/fastddsgen/default.nix
> @@ -35,7 +35,7 @@ let
>  
>      outputHashAlgo = "sha256";
>      outputHashMode = "recursive";
> -    outputHash = "sha256-wnnoyaO1QndAYrqmYu1fO6OJrP1NQs8IX4uh37dVntY=";
> +    outputHash = "sha256-ZGWTK665wIX/Biz4JDrbaU4EZNqT7Q8o6DSpziUd/SM=";
>    };
>  in
>  stdenv.mkDerivation {

Please use a separate commit for doing it.

From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightd: 5.1 -> 5.2
Date: Sat, 13 Mar 2021 19:07:39 +0000
Message-ID: <116136.rc593788550@nixpkgs.nixlore.dev>
In-Reply-To: <116136.rc593749372@nixpkgs.nixlore.dev>
References: <116136@nixpkgs.nixlore.dev> <116136.rc593749372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116136#discussion_r593788550
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clight/clightd.nix b/pkgs/applications/misc/clight/clightd.nix
> @@ -9,39 +9,32 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-BEGum0t+FrCTAEQwTsWeYpoIqimTAz+Bv/ZQPQ3fePY=";
> +    sha256 = "sha256-bb+PQsWLf4KnbzWUY6B42yHaDQKN9dtyfwSLe8FBaWU=";
>    };
>  
> -  patches = [
> -    # Not needed by next version bump
> -    (fetchpatch {

Resolved.

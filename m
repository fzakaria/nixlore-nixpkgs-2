From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft2-clone: 1.43 -> 1.44_fix
Date: Thu, 04 Mar 2021 16:25:15 +0000
Message-ID: <114900.rc587616160@nixpkgs.nixlore.dev>
In-Reply-To: <114900.rc586254424@nixpkgs.nixlore.dev>
References: <114900@nixpkgs.nixlore.dev> <114900.rc586254424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114900#discussion_r587616160
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ft2-clone/default.nix b/pkgs/applications/audio/ft2-clone/default.nix
> @@ -13,13 +13,13 @@
> [...]
> +  version = "1.44_fix";
>  
>    src = fetchFromGitHub {
>      owner = "8bitbubsy";
>      repo = "ft2-clone";
>      rev = "v${version}";
> -    sha256 = "sha256-OIQk7ngg1wsB6DFcxhrviPGlhzdaAWBi9C2roSNg1eI=";
> +    sha256 = "sha256-2HhG2cDzAvpSm655M1KQnjbfVvqqOZDz2ty7xnttskA=";

Yep.

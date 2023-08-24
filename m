From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcifpp: 5.1.0.1 -> 5.1.2
Date: Thu, 24 Aug 2023 13:46:57 +0000
Message-ID: <249716.rc1304355589@nixpkgs.nixlore.dev>
In-Reply-To: <249716.rc1304321021@nixpkgs.nixlore.dev>
References: <249716@nixpkgs.nixlore.dev> <249716.rc1304321021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249716#discussion_r1304355589
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcifpp/default.nix b/pkgs/development/libraries/libcifpp/default.nix
> @@ -3,30 +3,21 @@
> [...]
>      owner = "PDB-REDO";
>      repo = "libcifpp";
>      rev = "refs/tags/v${finalAttrs.version}";
> -    hash = "sha256-fAH7FIgJuitPUoacLnLs8uf9di5iM0c/2WHZqVjJOUE=";
> +    hash = "sha256-wx5D0kNKetgc/8LFAgNxTAwni+lJb2rajsxh0AASpeY=";
>    };
>  
> -  patches = [

Thanks for the review.
There is no problem removing this patch.
Thank you for checking dssp as well.

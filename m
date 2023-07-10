From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coloquinte: init at 0.3.1
Date: Mon, 10 Jul 2023 15:27:37 +0000
Message-ID: <237611.rc1258437337@nixpkgs.nixlore.dev>
In-Reply-To: <237611.patch.de3cc6244aec@nixpkgs.nixlore.dev>
References: <237611@nixpkgs.nixlore.dev> <237611.patch.de3cc6244aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237611#discussion_r1258437337
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20432,6 +20432,8 @@ with pkgs;
>  
>    collada-dom = callPackage ../development/libraries/collada-dom { };
>  
> +  coloquinte = callPackage ../development/libraries/science/electronics/coloquinte { };

The letter `l` comes after `g`, please can you add it after `cog` ?

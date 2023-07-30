From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] alt-server: init at 0.0.5
Date: Sun, 30 Jul 2023 18:36:51 +0000
Message-ID: <246161.rc1278602043@nixpkgs.nixlore.dev>
In-Reply-To: <246161.r1553680779@nixpkgs.nixlore.dev>
References: <246161@nixpkgs.nixlore.dev> <246161.r1553680779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246161#discussion_r1278602043
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -272,6 +272,8 @@ with pkgs;
>  
>    ast-grep = callPackage ../development/tools/misc/ast-grep { };
>  
> +  alt-server = callPackage ../tools/misc/alt-server { };

The letter `l` comes before the letter `s`. Please update.

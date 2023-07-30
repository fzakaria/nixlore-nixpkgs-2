From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] alt-server: init at 0.0.5
Date: Sun, 30 Jul 2023 19:02:31 +0000
Message-ID: <246161.rc1278604759@nixpkgs.nixlore.dev>
In-Reply-To: <246161.r1553683506@nixpkgs.nixlore.dev>
References: <246161@nixpkgs.nixlore.dev> <246161.r1553683506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246161#discussion_r1278604759
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -272,6 +274,7 @@ with pkgs;
>  
>    ast-grep = callPackage ../development/tools/misc/ast-grep { };
>  
> +

This is an unrelated change, please revert.

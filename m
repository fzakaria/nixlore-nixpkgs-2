From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restinio: init 0.6.13
Date: Tue, 05 Oct 2021 00:08:49 +0000
Message-ID: <140439.rc721797072@nixpkgs.nixlore.dev>
In-Reply-To: <140439.rc721184189@nixpkgs.nixlore.dev>
References: <140439@nixpkgs.nixlore.dev> <140439.rc721184189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140439#discussion_r721797072
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33064,4 +33064,6 @@ with pkgs;
>    zthrottle = callPackage ../tools/misc/zthrottle { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  restinio = callPackage ../development/libraries/restinio {};

Done.

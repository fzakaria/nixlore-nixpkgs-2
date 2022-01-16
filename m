From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httpagentparser: init at 1.9.1
Date: Sun, 16 Jan 2022 15:00:22 +0000
Message-ID: <155217.rc785453735@nixpkgs.nixlore.dev>
In-Reply-To: <155217.rc785452225@nixpkgs.nixlore.dev>
References: <155217@nixpkgs.nixlore.dev> <155217.rc785452225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155217#discussion_r785453735
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3723,6 +3723,8 @@ in {
>  
>    HTSeq = callPackage ../development/python-modules/HTSeq { };
>  
> +  httpagentparser = callPackage ../development/python-modules/httpagentparser { };
> +

ups. wrong line..

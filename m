From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twiggy: init at 0.7.0
Date: Tue, 02 Aug 2022 13:34:56 +0000
Message-ID: <184584.rc935604027@nixpkgs.nixlore.dev>
In-Reply-To: <184584.rc935543046@nixpkgs.nixlore.dev>
References: <184584@nixpkgs.nixlore.dev> <184584.rc935543046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184584#discussion_r935604027
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35692,6 +35692,8 @@ with pkgs;
>  
>    yabasic = callPackage ../development/interpreters/yabasic { };
>  
> +  twiggy = callPackage ../development/tools/twiggy { };

Done

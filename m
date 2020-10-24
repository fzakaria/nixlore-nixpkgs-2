From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-cli-linux: init at 1.6.0
Date: Sat, 24 Oct 2020 13:15:56 +0000
Message-ID: <101547.rc511447587@nixpkgs.nixlore.dev>
In-Reply-To: <101547.rc511442451@nixpkgs.nixlore.dev>
References: <101547@nixpkgs.nixlore.dev> <101547.rc511442451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101547#discussion_r511447587
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6732,6 +6734,8 @@ in {
>  
>    splinter = callPackage ../development/python-modules/splinter { };
>  
> +  spotify-cli-linux = callPackage ../development/python-modules/spotify-cli-linux { };

Ok, sorry, moving it over..

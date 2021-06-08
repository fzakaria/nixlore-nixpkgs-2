From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.selectors34: drop
Date: Tue, 08 Jun 2021 15:24:01 +0000
Message-ID: <124897.rc647551507@nixpkgs.nixlore.dev>
In-Reply-To: <124897.rc642867605@nixpkgs.nixlore.dev>
References: <124897@nixpkgs.nixlore.dev> <124897.rc642867605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124897#discussion_r647551507
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7535,8 +7535,6 @@ in {
>  
>    selectors2 = callPackage ../development/python-modules/selectors2 { };
>  
> -  selectors34 = callPackage ../development/python-modules/selectors34 { };

Sorry, I'm still not sure what you are requesting here .. we usually don't put notes on removed python packages as we do with with application packages.

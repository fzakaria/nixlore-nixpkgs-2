From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notifymuch: Init at 0.1
Date: Thu, 09 Jul 2020 17:37:24 +0000
Message-ID: <92797.rc452382637@nixpkgs.nixlore.dev>
In-Reply-To: <92797.patch.5fd9e2e638bc@nixpkgs.nixlore.dev>
References: <92797@nixpkgs.nixlore.dev> <92797.patch.5fd9e2e638bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92797#discussion_r452382637
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1027,7 +1027,7 @@ in {
>    nvchecker = callPackage ../development/python-modules/nvchecker { };
>  
>    numericalunits = callPackage ../development/python-modules/numericalunits { };
> -

There's a couple of unwanted spaces changes

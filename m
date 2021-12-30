From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.{brother-ql,packbits}: init
Date: Thu, 30 Dec 2021 21:49:12 +0000
Message-ID: <152807.rc776874891@nixpkgs.nixlore.dev>
In-Reply-To: <152807.rc776874295@nixpkgs.nixlore.dev>
References: <152807@nixpkgs.nixlore.dev> <152807.rc776874295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152807#discussion_r776874891
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1320,6 +1320,8 @@ in {
>  
>    brother = callPackage ../development/python-modules/brother { };
>  
> +  brother_ql = callPackage ../development/python-modules/brother_ql { };

Fixed link: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines

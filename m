From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-docs: Various small improvements
Date: Sun, 15 Jan 2023 18:59:25 +0000
Message-ID: <210922.rc1070666590@nixpkgs.nixlore.dev>
In-Reply-To: <210922.rc1070662094@nixpkgs.nixlore.dev>
References: <210922@nixpkgs.nixlore.dev> <210922.rc1070662094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210922#discussion_r1070666590
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -644,7 +739,7 @@ haskellPackages.haskell-ci.overrideScope (self: super: {
>  
>  The custom interface comes into play when you want to override the arguments
>  passed to `haskellPackages.mkDerivation`. For this, the function `overrideCabal`
> -from `haskell.lib.compose` is used. E.g. if you want to install a man page
> +from `haskell.lib.compose` is used. E.g., if you want to install a man page

After consulting the internet my decision seems to not be completely wrong.

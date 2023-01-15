From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-docs: Various small improvements
Date: Sun, 15 Jan 2023 18:49:27 +0000
Message-ID: <210922.rc1070664995@nixpkgs.nixlore.dev>
In-Reply-To: <210922.rc1070661456@nixpkgs.nixlore.dev>
References: <210922@nixpkgs.nixlore.dev> <210922.rc1070661456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210922#discussion_r1070664995
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -519,7 +571,7 @@ enter a shell with all the package's dependencies available using `nix-shell
>  -A env default.nix`. If you have `cabal-install` installed globally, it'll work
>  inside the shell as expected.
>  
> -### shellFor {#ssec-haskell-shellFor}
> +### shellFor {#sec-haskell-shellFor}

Okay, then let's do it. There are pre-existing anchors with both schemes in the manual, so it hardly matters.

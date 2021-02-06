From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.readline: fix Setup.hs to work with Cabal 3
Date: Sat, 06 Feb 2021 01:37:41 +0000
Message-ID: <111985.rc571334107@nixpkgs.nixlore.dev>
In-Reply-To: <111985.rc570816187@nixpkgs.nixlore.dev>
References: <111985@nixpkgs.nixlore.dev> <111985.rc570816187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111985#discussion_r571334107
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch b/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch
> @@ -0,0 +1,8 @@
> +--- a/Setup.hs	2021-02-04 14:01:09.557970245 +0100

Could create an issue upstream (or send a PR fixing this)?

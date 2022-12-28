From: "harryprayiv" <harryprayiv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages: multistate-0.8.0.4 broken
Date: Wed, 28 Dec 2022 02:54:23 +0000
Message-ID: <207971.c1366329421@nixpkgs.nixlore.dev>
In-Reply-To: <207971@nixpkgs.nixlore.dev>
References: <207971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207971#issuecomment-1366329421
X-GitHub-Login: harryprayiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this issue too.  It is failing in all of my configs.

`error: Package ‘multistate-0.8.0.4’ in /nix/store/wh4nnz2ga9lpxl406ia1cnsi891xaa4x-source/pkgs/development/haskell-modules/hackage-packages.nix:197386 is marked as broken, refusing to evaluate.`

Literally, my entire window manager (Xmonad) depends on this one package.

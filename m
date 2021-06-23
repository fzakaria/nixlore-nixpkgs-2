From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Wed, 23 Jun 2021 21:54:02 +0000
Message-ID: <127948.rc657487051@nixpkgs.nixlore.dev>
In-Reply-To: <127948.patch.c454c6855ee7@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev> <127948.patch.c454c6855ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#discussion_r657487051
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -72,7 +79,7 @@ stdenv.mkDerivation rec {
>      description = "A purely functional programming language with first class types";
>      homepage = "https://github.com/idris-lang/Idris2";
>      license = lib.licenses.bsd3;
> -    maintainers = with lib.maintainers; [ wchresta ];
> +    maintainers = with lib.maintainers; [ fabianhjr wchresta ];

Nice :)

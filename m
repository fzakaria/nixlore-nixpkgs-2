From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Tue, 21 Sep 2021 07:03:37 +0000
Message-ID: <136655.rc712755931@nixpkgs.nixlore.dev>
In-Reply-To: <136655.rc712754470@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev> <136655.rc712754470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#discussion_r712755931
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
> @@ -3,6 +3,7 @@
>  , fetchurl
>  , gcc7
>  , gcc9
> +, gcc11

So did I! Should be fixed in https://github.com/NixOS/nixpkgs/commit/0981d9473f646678a7279df30530c5ba51519ebe

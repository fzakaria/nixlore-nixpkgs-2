From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] blas/lapack: increase flexibility of wrappers
Date: Fri, 11 Feb 2022 15:25:24 +0000
Message-ID: <158484.rc804754795@nixpkgs.nixlore.dev>
In-Reply-To: <158484.rc804661309@nixpkgs.nixlore.dev>
References: <158484@nixpkgs.nixlore.dev> <158484.rc804661309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158484#discussion_r804754795
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv
>  , lapack-reference, openblasCompat, openblas

fixed

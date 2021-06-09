From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 8.0 -> 8.1
Date: Wed, 09 Jun 2021 23:08:14 +0000
Message-ID: <125283.rc648741148@nixpkgs.nixlore.dev>
In-Reply-To: <125283.patch.2377c7ea6186@nixpkgs.nixlore.dev>
References: <125283@nixpkgs.nixlore.dev> <125283.patch.2377c7ea6186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125283#discussion_r648741148
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
> @@ -47,7 +47,7 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "racket";
> -  version = "8.0"; # always change at once with ./minimal.nix
> +  version = "8.1"; # always change at once with ./minimal.nix

stale comment?

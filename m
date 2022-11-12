From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.64.0 -> 1.65.0
Date: Sat, 12 Nov 2022 17:40:06 +0000
Message-ID: <199664.rc1020787213@nixpkgs.nixlore.dev>
In-Reply-To: <199664.rc1020192908@nixpkgs.nixlore.dev>
References: <199664@nixpkgs.nixlore.dev> <199664.rc1020192908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199664#discussion_r1020787213
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -25,7 +26,16 @@ rustPlatform.buildRustPackage rec {
>      rev = "v${version}";
>      sha256 = "sha256-YDlZYYKibq8eAeGkU1qtTrJC0UF4YOK7XzkxWZjoQhM=";
>    };
> -  cargoSha256 = "sha256-3mXjAD4kzAaiFkK9XFEy7Df+ko6jHfWAle7gAoHxb7E=";
> +

Absolutely, done!

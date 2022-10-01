From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.checkseum:_0.3.4_=E2=86=92_0.4.0?=
Date: Sat, 01 Oct 2022 21:18:48 +0000
Message-ID: <193737.rc985145890@nixpkgs.nixlore.dev>
In-Reply-To: <193737.rc985103408@nixpkgs.nixlore.dev>
References: <193737@nixpkgs.nixlore.dev> <193737.rc985103408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193737#discussion_r985145890
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/checkseum/default.nix b/pkgs/development/ocaml-modules/checkseum/default.nix
> @@ -6,14 +6,14 @@
> [...]
>    pname = "checkseum";
>  
>    minimalOCamlVersion = "4.07";
>  
>    src = fetchurl {
>      url = "https://github.com/mirage/checkseum/releases/download/v${version}/checkseum-${version}.tbz";
> -    sha256 = "sha256-BL4BOwxXORrkOOba4QjRSetm8bF9JmlKHSFPq24+1zg=";
> +    sha256 = "sha256-K6QPMts5+hxH2a+WQ1N0lwMBoshG2T0bSozNgzRvAlo=";

Something like the updater for the Emacs Lisp packages, that updates the whole MELPA sets.

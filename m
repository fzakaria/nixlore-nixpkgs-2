From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: 0.5.2 -> 0.6.6
Date: Sun, 25 Jun 2023 15:59:47 +0000
Message-ID: <238693.rc1241227391@nixpkgs.nixlore.dev>
In-Reply-To: <238693.patch.0e1992f5e198@nixpkgs.nixlore.dev>
References: <238693@nixpkgs.nixlore.dev> <238693.patch.0e1992f5e198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238693#discussion_r1241227391
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ast-grep/default.nix b/pkgs/development/tools/misc/ast-grep/default.nix
> @@ -6,16 +6,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "ast-grep";
> -  version = "0.5.2";
> +  version = "0.6.6";

@Lord-Valen Mind updating to the latest release? Sorry for the initial delay.

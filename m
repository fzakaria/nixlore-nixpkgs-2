From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grex: 1.4.2 -> 1.4.4
Date: Thu, 24 Aug 2023 22:39:26 +0000
Message-ID: <251182.rc1304940431@nixpkgs.nixlore.dev>
In-Reply-To: <251182.rc1304889165@nixpkgs.nixlore.dev>
References: <251182@nixpkgs.nixlore.dev> <251182.rc1304889165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251182#discussion_r1304940431
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grex/default.nix b/pkgs/tools/misc/grex/default.nix
> @@ -6,16 +6,16 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "grex";
> -  version = "1.4.2";
> +  version = "1.4.4";
>  
>    src = fetchFromGitHub {
>      owner = "pemistahl";
>      repo = pname;

Done.

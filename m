From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coder: 0.12.5 -> 0.13.1
Date: Sat, 03 Dec 2022 07:24:35 +0000
Message-ID: <204244.rc1038743437@nixpkgs.nixlore.dev>
In-Reply-To: <204244.patch.4201556c090a@nixpkgs.nixlore.dev>
References: <204244@nixpkgs.nixlore.dev> <204244.patch.4201556c090a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204244#discussion_r1038743437
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -5,7 +5,7 @@
>  }:
>  buildGoModule rec {
>    pname = "coder";
> -  version = "0.12.5";
> +  version = "0.13.1";

TODO: resolve checksums.

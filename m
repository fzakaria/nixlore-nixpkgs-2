From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: 2.6.13 -> 2.7.1
Date: Mon, 14 Dec 2026 01:38:53 +0000
Message-ID: <571737.rc4907439539@nixpkgs.nixlore.dev>
In-Reply-To: <571737.patch.45928e79c291@nixpkgs.nixlore.dev>
References: <571737@nixpkgs.nixlore.dev> <571737.patch.45928e79c291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571737#discussion_r4907439539
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
> @@ -22,11 +22,11 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "openldap";
> -  version = "2.6.13";
> +  version = "2.7.1";

2.7.2 is out, if you'd like to update to that

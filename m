From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: etc
Date: Wed, 25 May 2022 15:12:26 +0000
Message-ID: <173112.rc881779229@nixpkgs.nixlore.dev>
In-Reply-To: <173112.rc881647670@nixpkgs.nixlore.dev>
References: <173112@nixpkgs.nixlore.dev> <173112.rc881647670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173112#discussion_r881779229
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
> @@ -1,12 +1,13 @@
> -{ stdenv, lib, fetchzip, buildDunePackage, camlp5
> +{ stdenv, lib, fetchzip, bash

fixed

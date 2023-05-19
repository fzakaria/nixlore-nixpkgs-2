From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-i18n-helpers: init 0.1.0
Date: Fri, 19 May 2023 14:58:27 +0000
Message-ID: <232486.rc1199064039@nixpkgs.nixlore.dev>
In-Reply-To: <232486.patch.bd1519efc9bb@nixpkgs.nixlore.dev>
References: <232486@nixpkgs.nixlore.dev> <232486.patch.bd1519efc9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232486#discussion_r1199064039
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-i18n-helpers/default.nix b/pkgs/tools/text/mdbook-i18n-helpers/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, fetchFromGitHub, rustPlatform }:

It would be appropriate to take one argument per line.

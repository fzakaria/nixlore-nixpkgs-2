From: "kkharji" <kkharji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-chef: init at 0.1.50
Date: Wed, 14 Dec 2022 18:07:00 +0000
Message-ID: <206068.rc1048798920@nixpkgs.nixlore.dev>
In-Reply-To: <206068.rc1048779515@nixpkgs.nixlore.dev>
References: <206068@nixpkgs.nixlore.dev> <206068.rc1048779515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206068#discussion_r1048798920
X-GitHub-Login: kkharji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-chef/default.nix b/pkgs/development/tools/rust/cargo-chef/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, fetchurl, runCommand, fetchCrate, rustPlatform, Security, openssl

Thanks @Artturin I will work on it

From: "jjettenCamunda" <jjettenCamunda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zbctl: init at 8.0.6
Date: Mon, 12 Sep 2022 17:21:35 +0000
Message-ID: <190114.rc968695839@nixpkgs.nixlore.dev>
In-Reply-To: <190114.rc967718799@nixpkgs.nixlore.dev>
References: <190114@nixpkgs.nixlore.dev> <190114.rc967718799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190114#discussion_r968695839
X-GitHub-Login: jjettenCamunda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/zbctl/default.nix b/pkgs/tools/admin/zbctl/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenv, fetchurl, coreutils }:
> +
> +stdenv.mkDerivation rec {

Done

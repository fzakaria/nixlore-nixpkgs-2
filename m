From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-maat: init at 1.0.3
Date: Sat, 02 Sep 2023 08:57:21 +0000
Message-ID: <208350.rc1313784323@nixpkgs.nixlore.dev>
In-Reply-To: <208350.rc1221675826@nixpkgs.nixlore.dev>
References: <208350@nixpkgs.nixlore.dev> <208350.rc1221675826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208350#discussion_r1313784323
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/code-maat/default.nix b/pkgs/development/tools/code-maat/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchurl, makeWrapper, jre }:
> +
> +stdenv.mkDerivation rec {

Oh, TIL, thank you for the suggestion and the links :pray: 

Done

From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apgdiff: init at 2.7.0
Date: Fri, 11 Nov 2022 03:11:06 +0000
Message-ID: <200615.rc1019792766@nixpkgs.nixlore.dev>
In-Reply-To: <200615.rc1019787697@nixpkgs.nixlore.dev>
References: <200615@nixpkgs.nixlore.dev> <200615.rc1019787697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200615#discussion_r1019792766
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/apgdiff/default.nix b/pkgs/development/tools/database/apgdiff/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchurl, makeWrapper, jre }:
> +let version = "2.7.0";

Just heard about it, awesome! Changing ASAP

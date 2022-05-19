From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rt-tests: init at 2.3
Date: Thu, 19 May 2022 09:33:48 +0000
Message-ID: <172330.rc876837925@nixpkgs.nixlore.dev>
In-Reply-To: <172330.rc869572544@nixpkgs.nixlore.dev>
References: <172330@nixpkgs.nixlore.dev> <172330.rc869572544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172330#discussion_r876837925
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rt-tests/default.nix b/pkgs/os-specific/linux/rt-tests/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, lib, fetchurl, pkgs }:

because I have messed up and overwrote this change. fixed now

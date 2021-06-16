From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 01:14:52 +0000
Message-ID: <126894.rc652276161@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.2588c8d4cdb2@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.2588c8d4cdb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r652276161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wiggle/default.nix b/pkgs/development/tools/wiggle/default.nix
> @@ -1,12 +1,15 @@
> -{ lib, stdenv, fetchurl, ncurses, groff }:

I already fixed this package in https://github.com/NixOS/nixpkgs/commit/2b6b345900f470dde8bdbeea24fddf9ff37749ed. It would be great if you could drop the changes from this PR to prevent a merge conflict.

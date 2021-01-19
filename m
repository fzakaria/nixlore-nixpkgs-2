From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: stdenv.lib -> lib
Date: Tue, 19 Jan 2021 22:49:35 +0000
Message-ID: <109665.rc560551796@nixpkgs.nixlore.dev>
In-Reply-To: <109665.patch.66dc9dbb59f0@nixpkgs.nixlore.dev>
References: <109665@nixpkgs.nixlore.dev> <109665.patch.66dc9dbb59f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109665#discussion_r560551796
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gnu.nix b/nixos/modules/config/gnu.nix
> @@ -1,11 +1,9 @@
>  { config, lib, pkgs, ... }:
>  
> -with lib;

Good riddance!
:heart:

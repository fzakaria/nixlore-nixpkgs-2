From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yazi: init
Date: Sun, 03 Sep 2023 08:22:30 +0000
Message-ID: <253071.rc1314173327@nixpkgs.nixlore.dev>
In-Reply-To: <253071.rc1314172098@nixpkgs.nixlore.dev>
References: <253071@nixpkgs.nixlore.dev> <253071.rc1314172098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253071#discussion_r1314173327
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/yazi.nix b/nixos/modules/programs/yazi.nix
> @@ -0,0 +1,49 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

Fixed.

From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Wed, 26 Jul 2023 18:35:40 +0000
Message-ID: <245511.rc1275350857@nixpkgs.nixlore.dev>
In-Reply-To: <245511.rc1275197667@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.rc1275197667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r1275350857
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fwenv.nix b/nixos/modules/hardware/fwenv.nix
> @@ -0,0 +1,67 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

If I must... I removed it.

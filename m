From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Wed, 26 Jul 2023 16:09:03 +0000
Message-ID: <245511.rc1275197667@nixpkgs.nixlore.dev>
In-Reply-To: <245511.r1548120958@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.r1548120958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r1275197667
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fwenv.nix b/nixos/modules/hardware/fwenv.nix
> @@ -0,0 +1,67 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

```suggestion
```

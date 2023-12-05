From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Tue, 05 Dec 2023 01:47:27 +0000
Message-ID: <167220.rc1414744025@nixpkgs.nixlore.dev>
In-Reply-To: <167220.patch.b57d2f4f1ee1@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.patch.b57d2f4f1ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r1414744025
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/yottadb.nix b/nixos/modules/programs/yottadb.nix
> @@ -0,0 +1,40 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

```suggestion
```

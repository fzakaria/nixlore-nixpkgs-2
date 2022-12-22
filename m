From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 22 Dec 2022 01:50:14 +0000
Message-ID: <201562.rc1055006795@nixpkgs.nixlore.dev>
In-Reply-To: <201562.r1226999081@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.r1226999081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055006795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/default.nix b/nixos/modules/services/monitoring/osquery/default.nix
> @@ -0,0 +1,78 @@
> +{ config, lib, pkgs, ... }:
> +
> +with builtins;

```suggestion
```

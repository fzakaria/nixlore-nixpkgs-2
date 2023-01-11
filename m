From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Wed, 11 Jan 2023 19:48:10 +0000
Message-ID: <209733.rc1067395752@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1066456713@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1066456713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1067395752
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qdmr.nix b/nixos/modules/programs/qdmr.nix
> @@ -0,0 +1,29 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

Is [this](https://github.com/NixOS/nixpkgs/compare/7971374641bd1a2ab2848b17263cbfa719b99613..c049bb77a227ea7593640e36f557a1fee318eec5) better now?

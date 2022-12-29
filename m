From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: init at 1.12.0
Date: Thu, 29 Dec 2022 14:43:40 +0000
Message-ID: <208196.rc1058991368@nixpkgs.nixlore.dev>
In-Reply-To: <208196.rc1058924099@nixpkgs.nixlore.dev>
References: <208196@nixpkgs.nixlore.dev> <208196.rc1058924099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208196#discussion_r1058991368
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kasmweb.nix b/nixos/modules/services/web-apps/kasmweb.nix
> @@ -0,0 +1,342 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

I'll fix this.

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pop-launcher-plugin-duckduckgo-bangs: init at 1.3.0
Date: Mon, 18 Nov 2024 13:56:44 +0000
Message-ID: <250658.rc1846633628@nixpkgs.nixlore.dev>
In-Reply-To: <250658.patch.a324839eeab0@nixpkgs.nixlore.dev>
References: <250658@nixpkgs.nixlore.dev> <250658.patch.a324839eeab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250658#discussion_r1846633628
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pop-launcher-plugin-duckduckgo-bangs/package.nix b/pkgs/by-name/po/pop-launcher-plugin-duckduckgo-bangs/package.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchFromGitHub, rustPlatform, makeWrapper, curl }:

Please format with the new formatter.

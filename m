From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wizer: init at 1.4.0
Date: Mon, 01 Aug 2022 18:02:27 +0000
Message-ID: <184597.rc934783675@nixpkgs.nixlore.dev>
In-Reply-To: <184597.rc934767959@nixpkgs.nixlore.dev>
References: <184597@nixpkgs.nixlore.dev> <184597.rc934767959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184597#discussion_r934783675
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wizer/default.nix b/pkgs/development/tools/wizer/default.nix
> @@ -0,0 +1,31 @@
> +{ fetchCrate, lib, rustPlatform }:

Works for me, and glad to be aware of this best practice!

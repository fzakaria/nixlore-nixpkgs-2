From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.uv: init at 0.3.0
Date: Mon, 19 Jun 2023 21:03:55 +0000
Message-ID: <238329.rc1234476508@nixpkgs.nixlore.dev>
In-Reply-To: <238329.rc1233138730@nixpkgs.nixlore.dev>
References: <238329@nixpkgs.nixlore.dev> <238329.rc1233138730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238329#discussion_r1234476508
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/uv/default.nix b/pkgs/development/php-packages/uv/default.nix
> @@ -0,0 +1,17 @@
> +{ buildPecl, lib, libuv }:
> +
> +buildPecl {

Ok, it's fetched from GitHub now.

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Tue, 04 Apr 2023 22:01:21 +0000
Message-ID: <222633.rc1157811667@nixpkgs.nixlore.dev>
In-Reply-To: <222633.rc1156561198@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.rc1156561198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1157811667
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +, git
> +, glew
> +, SDL2
> +, zlib
> +, minizip
> +, libjpeg
> +, curl
> +, lua5_4

yes please.

From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfrotz: init at 2.52
Date: Thu, 06 Aug 2020 19:13:47 +0000
Message-ID: <94463.rc466629951@nixpkgs.nixlore.dev>
In-Reply-To: <94463.rc466613990@nixpkgs.nixlore.dev>
References: <94463@nixpkgs.nixlore.dev> <94463.rc466613990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94463#discussion_r466629951
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sfrotz/default.nix b/pkgs/games/sfrotz/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  libsndfile,
> +  libvorbis,
> +  pkg-config,
> +  SDL2,
> +  SDL2_mixer,
> +  stdenv,
> +  zlib
> +}:

Thanks, changed this.

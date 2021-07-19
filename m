From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Mon, 19 Jul 2021 15:18:01 +0000
Message-ID: <130105.rc672394106@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc668896631@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc668896631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r672394106
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    libdrm
> +    libuuid
> +    libXdamage
> +    libX11
> +    libXScrnSaver
> +    libXtst
> +    libxcb
> +    libxshmfence

Thanks for the explanation. Please re-check

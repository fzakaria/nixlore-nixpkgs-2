From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipqr: init at 1.0.0
Date: Fri, 22 Jul 2022 16:30:35 +0000
Message-ID: <182222.rc927818994@nixpkgs.nixlore.dev>
In-Reply-To: <182222.rc927142331@nixpkgs.nixlore.dev>
References: <182222@nixpkgs.nixlore.dev> <182222.rc927142331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182222#discussion_r927818994
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clipqr/default.nix b/pkgs/applications/misc/clipqr/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libGL
> +    mesa
> +    xorg.libX11.dev
> +    xorg.libXcursor
> +    xorg.libXext.dev
> +    xorg.libXi
> +    xorg.libXinerama
> +    xorg.libXrandr

Ahah ok I got it, sorry I'm pretty new to Nix. Thanks again, you are awesome :)

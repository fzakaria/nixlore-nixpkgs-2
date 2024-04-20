From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruppled-cursors, gruppled-lite-cursors: init at 1.0.0
Date: Sat, 20 Apr 2024 18:25:37 +0000
Message-ID: <242667.rc1573364064@nixpkgs.nixlore.dev>
In-Reply-To: <242667.rc1545772391@nixpkgs.nixlore.dev>
References: <242667@nixpkgs.nixlore.dev> <242667.rc1545772391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242667#discussion_r1573364064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28992,6 +28992,23 @@ with pkgs;
> [...]
> +        theme = "gruppled_white_lite";
> +      };
> +    })
> +    gruppled-black-cursors
> +    gruppled-black-lite-cursors
> +    gruppled-white-cursors
> +    gruppled-white-lite-cursors
> +    ;

I don't like it either...

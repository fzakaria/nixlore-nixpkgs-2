From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Fri, 05 Nov 2021 16:35:05 +0000
Message-ID: <144037.rc743814368@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739886952@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739886952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r743814368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MarbleMarcher/default.nix b/pkgs/games/MarbleMarcher/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +      anything you've seen before.
> +
> +      The goal of the game is to reach the flag as quickly as possible. But be
> +      careful not to fall off the level or get crushed by the fractal! There are
> +      24 levels to unlock.
> +    '';
> +
> +    maintainers = with maintainers; [ unclechu ];

>  I passed this module through nixfmt and this stayed unchanged.

nixfmt does not change whitespace.

From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoc: 0.27.0 -> 0.31.0
Date: Sat, 30 Sep 2023 12:03:27 +0000
Message-ID: <258051.rc1341951580@nixpkgs.nixlore.dev>
In-Reply-To: <258051.rc1341502994@nixpkgs.nixlore.dev>
References: <258051@nixpkgs.nixlore.dev> <258051.rc1341502994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258051#discussion_r1341951580
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmobile/package.nix b/pkgs/by-name/gm/gmobile/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    libinput
> +    glib
> +    gtk3
> +    gnome-desktop
> +    # For keybindings settings schemas
> +    gnome.mutter
> +    wayland
> +  ];

Stale

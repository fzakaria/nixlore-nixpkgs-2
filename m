From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netease-cloud-music: init at 1.2.1
Date: Sun, 16 Jul 2023 02:37:00 +0000
Message-ID: <243429.rc1264596439@nixpkgs.nixlore.dev>
In-Reply-To: <243429.rc1264576106@nixpkgs.nixlore.dev>
References: <243429@nixpkgs.nixlore.dev> <243429.rc1264576106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243429#discussion_r1264596439
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-cloud-music/default.nix b/pkgs/applications/audio/netease-cloud-music/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +    libogg
> +    libvorbis
> +    libsndfile
> +    libasyncns
> +    dbus-glib
> +    cups
> +    nspr
> +    gnome2.GConf

What is the alternative?

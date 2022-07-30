From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] showmethekey: init at 1.7.3
Date: Sat, 30 Jul 2022 05:57:21 +0000
Message-ID: <183559.rc933758053@nixpkgs.nixlore.dev>
In-Reply-To: <183559.rc933757595@nixpkgs.nixlore.dev>
References: <183559@nixpkgs.nixlore.dev> <183559.rc933757595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183559#discussion_r933758053
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/showmethekey/default.nix b/pkgs/applications/video/showmethekey/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ninja
> +    cairo
> +    pango
> +    json-glib
> +    pkg-config
> +    libevdev
> +    libinput
> +    libxkbcommon

Yup, looks like it. I missed those, sorry :/

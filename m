From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniplayer: init at 1.7.0
Date: Sat, 10 Sep 2022 19:43:40 +0000
Message-ID: <190380.rc967695401@nixpkgs.nixlore.dev>
In-Reply-To: <190380.rc967536254@nixpkgs.nixlore.dev>
References: <190380@nixpkgs.nixlore.dev> <190380.rc967536254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190380#discussion_r967695401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/miniplayer/default.nix b/pkgs/applications/audio/miniplayer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    colorthief
> +    ffmpeg-python
> +    mpd2
> +    pillow
> +    pixcat
> +    requests
> +    ueberzug
> +  ];

We should add a very short comment to make sure this question does not come up again.

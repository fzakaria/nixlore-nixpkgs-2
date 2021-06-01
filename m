From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Tue, 01 Jun 2021 10:08:44 +0000
Message-ID: <123287.rc642966863@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc642108078@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc642108078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642966863
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/pipeworld/default.nix b/pkgs/applications/window-managers/pipeworld/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    desktopName = "Pipeworld";
> +    exec = pname;
> +    comment = "Zooming-Tiling window manager for Arcan";
> +    type = "Application";
> +    terminal = "false";
> +  };
> +
> +

I keep it for consistency.

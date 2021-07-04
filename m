From: "wizardwatch" <wizardwatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtile: 0.0.16 -> 0.0.17
Date: Sun, 04 Jul 2021 03:00:00 +0000
Message-ID: <123257.rc663437552@nixpkgs.nixlore.dev>
In-Reply-To: <123257.patch.46d7bb063b86@nixpkgs.nixlore.dev>
References: <123257@nixpkgs.nixlore.dev> <123257.patch.46d7bb063b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123257#discussion_r663437552
X-GitHub-Login: wizardwatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
> @@ -1,66 +1,127 @@
> [...]
>      mpd2
>      psutil
> -    pyxdg
>      pygobject3
> +    pyxdg
> +    setuptools
> +    setuptools_scm
> +    xcffib

add librsvg

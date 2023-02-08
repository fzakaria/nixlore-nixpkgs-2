From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin(go-packages): init at 20.8
Date: Wed, 08 Feb 2023 10:25:10 +0000
Message-ID: <213522.rc1099936420@nixpkgs.nixlore.dev>
In-Reply-To: <213522.rc1094628992@nixpkgs.nixlore.dev>
References: <213522@nixpkgs.nixlore.dev> <213522.rc1094628992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213522#discussion_r1099936420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/deepin-pw-check/default.nix b/pkgs/desktops/deepin/go-package/deepin-pw-check/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +, libxcrypt
> +, gettext
> +, iniparser
> +, cracklib
> +, linux-pam
> +}:
> +
> +buildGoPackage rec {

Oh, well fine.

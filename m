From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Mon, 18 Jul 2022 14:52:58 +0000
Message-ID: <181863.rc923470637@nixpkgs.nixlore.dev>
In-Reply-To: <181863.rc923294521@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.rc923294521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r923470637
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  makeDesktopItem,
> +  makeWrapper,
> +  perl,
> +  unzip,
> +  webkitgtk,
> +  xorg,
> +  zlib,
> +}:

`nixpkgs-fmt`

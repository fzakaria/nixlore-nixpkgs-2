From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Sun, 11 Sep 2022 07:25:25 +0000
Message-ID: <189091.rc967774864@nixpkgs.nixlore.dev>
In-Reply-To: <189091.rc959410265@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.rc959410265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r967774864
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-shell/default.nix b/pkgs/desktops/gnome/core/gnome-shell/default.nix
> @@ -155,6 +156,7 @@ stdenv.mkDerivation rec {
>      gnome-settings-daemon
>      gobject-introspection
>      mesa
> +    libgda

Thanks for the pointers. Done.

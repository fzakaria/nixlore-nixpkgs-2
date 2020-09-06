From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 15:23:34 +0000
Message-ID: <97256.rc484082672@nixpkgs.nixlore.dev>
In-Reply-To: <97256.rc484081790@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.rc484081790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484082672
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,260 @@
> [...]
> +        gnome-menus
> +        gnome3.adwaita-icon-theme
> +        gtk3.out
> +        hicolor-icon-theme
> +        lightlocker
> +        nixos-artwork.wallpapers.simple-dark-gray
> +        onboard
> +        qgnomeplatform

It makes qt stuff look like gtk stuff... sounds like a good feature

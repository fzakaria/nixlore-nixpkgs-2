From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Wed, 14 Jul 2021 01:28:57 +0000
Message-ID: <124315.rc669214970@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc669214274@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc669214274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r669214970
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -26,4 +28,24 @@
> [...]
> +  # being replaced by automatic packaging where possible.
> +  #
> +  # The manually packaged ones:
> +  "EasyScreenCast@iacopodeenosee.gmail.com" = "easyScreenCast"; # extensionPortalSlug is "easyscreencast"
> +  "gnome-fuzzy-app-search@gnome-shell-extensions.Czarlie.gitlab.com" = "fuzzy-app-search"; # extensionPortalSlug is "gnome-fuzzy-app-search"
> +  "TopIcons@phocean.net" = "topicons-plus"; # extensionPortalSlug is "topicons"
> +  "paperwm@hedning:matrix.org" = "paperwm"; # is not on extensions.gnome.org
> +  "no-title-bar@jonaspoehler.de" = "no-title-bar" # extensionPortalSlug is "no-title-bar-forked"

I'm sorry, it's late.

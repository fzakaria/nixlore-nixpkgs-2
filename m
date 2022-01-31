From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-any-terminal: init at 0.2.15
Date: Mon, 31 Jan 2022 18:34:53 +0000
Message-ID: <157555.rc795955317@nixpkgs.nixlore.dev>
In-Reply-To: <157555@nixpkgs.nixlore.dev>
References: <157555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157555#discussion_r795955317
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/nautilus-open-any-terminal/default.nix b/pkgs/desktops/gnome/extensions/nautilus-open-any-terminal/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +, glib
> +, gtk3
> +, python3
> +, gsettings-desktop-schemas
> +, wrapGAppsHook
> +}:
> +
> +# nix-env-pwd-install gnomeExtensions.nautilus-open-any-terminal

?

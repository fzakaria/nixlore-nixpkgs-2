From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srain: init at 1.3.0
Date: Mon, 08 Nov 2021 14:06:22 +0000
Message-ID: <145069.rc744755438@nixpkgs.nixlore.dev>
In-Reply-To: <145069.rc744749294@nixpkgs.nixlore.dev>
References: <145069@nixpkgs.nixlore.dev> <145069.rc744749294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145069#discussion_r744755438
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/srain/default.nix b/pkgs/applications/networking/irc/srain/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, libsecret
> +, openssl
> +, gettext
> +, glib
> +, glib-networking
> +, appstream-glib
> +, dbus-glib
> +, python3Packages # sphinx-build

Applied

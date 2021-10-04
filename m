From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.unite: remove manually packaging and use extension override
Date: Mon, 04 Oct 2021 12:40:23 +0000
Message-ID: <140298.rc721324247@nixpkgs.nixlore.dev>
In-Reply-To: <140298.rc720823416@nixpkgs.nixlore.dev>
References: <140298@nixpkgs.nixlore.dev> <140298.rc720823416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140298#discussion_r721324247
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -2,6 +2,7 @@
>    lib,
>    ddcutil,
>    gjs,
> +  xprop,
>  }:

Supersandro considered harmful.

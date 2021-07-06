From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] applications/networking: /s/name/pname&version/
Date: Tue, 06 Jul 2021 12:10:13 +0000
Message-ID: <129359.rc664496525@nixpkgs.nixlore.dev>
In-Reply-To: <129359.rc664116870@nixpkgs.nixlore.dev>
References: <129359@nixpkgs.nixlore.dev> <129359.rc664116870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129359#discussion_r664496525
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/skype4pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/skype4pidgin/default.nix
> @@ -1,41 +0,0 @@
> -{ lib, stdenv, fetchurl, pkg-config, pidgin, libnotify, gdk-pixbuf, glib, dbus

where should the alias point to?

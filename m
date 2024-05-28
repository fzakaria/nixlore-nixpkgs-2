From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.nautilus: No thumbnails for heic/heif files
Date: Tue, 28 May 2024 18:22:16 +0000
Message-ID: <164021.c2135862304@nixpkgs.nixlore.dev>
In-Reply-To: <164021@nixpkgs.nixlore.dev>
References: <164021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164021#issuecomment-2135862304
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cinnamon links everything in `/share` just like GNOME:

https://github.com/NixOS/nixpkgs/blob/535b744c25ba95c29dd1b9a9c67268236e75934e/nixos/modules/services/x11/desktop-managers/cinnamon.nix#L210

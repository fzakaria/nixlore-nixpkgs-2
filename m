From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon Desktop Environment: Gala crashes when logging in when using a device with a touchscreen
Date: Tue, 06 Oct 2020 06:16:48 +0000
Message-ID: <99674.c704054305@nixpkgs.nixlore.dev>
In-Reply-To: <99674@nixpkgs.nixlore.dev>
References: <99674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99674#issuecomment-704054305
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, so it seems I ported to an API that didn't exist for me :grin:  This commit https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/commit/bbeb97900cbac8438341a92f11c6cc8340c014f2 isn't going to be in the fork of g-s-d we use in pantheon `3.30.2`

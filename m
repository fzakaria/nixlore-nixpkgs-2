From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking GNOME 3.38 update in September
Date: Sun, 20 Sep 2020 20:00:06 +0000
Message-ID: <95248.c695829368@nixpkgs.nixlore.dev>
In-Reply-To: <95248@nixpkgs.nixlore.dev>
References: <95248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95248#issuecomment-695829368
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, I guess that only existed in 3.34 https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/3.34.0/meson_options.txt#L3, so we need to drop that flag in `gnome-control-center`. Though basically the same code could be used.

From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to start xdg-desktop-portal-gnome after logging on Gnome
Date: Wed, 05 Jun 2024 23:12:16 +0000
Message-ID: <206630.c2151107718@nixpkgs.nixlore.dev>
In-Reply-To: <206630@nixpkgs.nixlore.dev>
References: <206630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206630#issuecomment-2151107718
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of more recent nixos this is no longer an issue for me, and I no longer need to mask xdg-desktop-portal-gnome.

Curiously, on my box where I use sway, the xdg-desktop-portal-gnome service doesn't start until I manually start it, but even then it isn't causing any notable problems with applications such as Firefox,

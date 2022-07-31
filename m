From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver warning
Date: Sun, 31 Jul 2022 19:57:16 +0000
Message-ID: <130218.c1200489283@nixpkgs.nixlore.dev>
In-Reply-To: <130218@nixpkgs.nixlore.dev>
References: <130218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130218#issuecomment-1200489283
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a [NixOS module for xscreensaver](https://github.com/aidalgol/nixpkgs/blob/xscreensaver-nixos-module/nixos/modules/services/x11/xscreensaver.nix) on a branch (on my fork), along with a [NixOS test](https://github.com/aidalgol/nixpkgs/blob/xscreensaver-nixos-module/nixos/tests/xscreensaver.nix), but I am yet to get `xscreensaver` to use the `xscreensaver-auth` setuid wrapper.

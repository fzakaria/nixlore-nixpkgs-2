From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bspwm config not being updated
Date: Tue, 23 Jun 2020 06:54:09 +0000
Message-ID: <91337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91337
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `services.xserver.windowManager.bspwm`, and when I update `home/.config/bspwm/bspwmrc` and run `nixos-rebuild switch`, nothing changes.

**Context**
https://github.com/itshaydendev/starnix/blob/master/modules/x/bspwm.nix
https://github.com/itshaydendev/starnix/blob/master/home/.config/bspwm/bspwmrc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91337

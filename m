From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbutils: switch to pname + version
Date: Wed, 18 Aug 2021 00:26:30 +0000
Message-ID: <134554.c900720026@nixpkgs.nixlore.dev>
In-Reply-To: <134554@nixpkgs.nixlore.dev>
References: <134554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134554#issuecomment-900720026
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134554` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt512.plasma-thunderbolt
- libsForQt514.discover
- libsForQt514.plasma-thunderbolt

  7 packages failed to build:

- bolt
- discover (libsForQt5.discover)
- fwupd
- gnome-firmware-updater
- gnome.gnome-software
- plasma-thunderbolt (libsForQt5.plasma-thunderbolt)
- umockdev

  22 packages built:

- aircrackng (aircrack-ng)
- bottles
- fusionInventory
- gnome.gnome-boxes
- hplip
- hplipWithPlugin
- kodiPackages.steam-launcher
- lutris
- playonlinux
- protontricks
- remmina
- spice-gtk (spice_gtk)
- steam
- steam-run
- steam-run-native
- steam-tui
- steamcmd
- usbutils
- virtmanager (virt-manager)
- virtmanager-qt (virt-manager-qt)
- virtviewer (virt-viewer)
- wifite2

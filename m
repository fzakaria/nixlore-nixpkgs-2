From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Update packages from libimobiledevice repository
Date: Mon, 05 Jun 2023 09:02:10 +0000
Message-ID: <236033.c1576408733@nixpkgs.nixlore.dev>
In-Reply-To: <236033@nixpkgs.nixlore.dev>
References: <236033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236033#issuecomment-1576408733
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 236033` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  36 packages marked as broken and skipped:

- almanah
- gnome-recipes
- gnome.gnome-music
- gnome.gvfs
- gnome2.gvfs
- grilo-plugins
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.joystick
- kodiPackages.libretro
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-snes9x
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-sftp
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- mate.mate-power-manager
- mojave-gtk-theme
- rpiplay
- vimix-gtk-themes
- waybar
- whitesur-gtk-theme
- xfce.xfce4-weather-plugin

  22 packages failed to build:

- evolution-data-server (gnome.evolution-data-server)
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev (gnome.evolution-data-server.dev)
- folks
- folks.dev
- folks.devdoc
- gnome-online-accounts
- gnome-online-accounts.dev
- gnome.gnome-calendar
- gvfs
- ideviceinstaller
- idevicerestore
- ifuse
- libimobiledevice
- libimobiledevice-glue
- libimobiledevice-glue.dev
- libimobiledevice.dev
- libirecovery
- libirecovery.dev
- libusbmuxd
- usbmuxd

  5 packages built:

- ldid
- libplist
- libplist.bin
- libplist.dev
- uxplay

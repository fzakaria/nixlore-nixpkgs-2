From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.14.7 -> 4.15.0
Date: Wed, 22 Sep 2021 19:26:41 +0000
Message-ID: <138977.c925251759@nixpkgs.nixlore.dev>
In-Reply-To: <138977@nixpkgs.nixlore.dev>
References: <138977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138977#issuecomment-925251759
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138977` at 616690dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- collectd
- collectd-data
- libvirt_5_9_0
- libvmi
- obs-studio-plugins.obs-ndi

  153 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- arcan.arcan
- ffmpeg-full (arcan.ffmpeg)
- arcan.xarcan
- autofs5
- bareos
- bubblemail
- calls
- ...

  28 packages built successfully:

- enum4linux
- enum4linux-ng
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome.cheese
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- gnome.gvfs
- libgdata (gnome.libgdata)
- gnome.nautilus
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- gvfs (gnome2.gvfs)
- haskellPackages.libzfs
- libsForQt5.kdenetwork-filesharing (libsForQt515.kdenetwork-filesharing ,plasma5Packages.kdenetwork-filesharing)
- libvirt
- python38Packages.pysmbc
- python39Packages.pysmbc
- rabbitvcs
- samba (samba4)
- sambaFull (samba4Full)
- sanoid
- smbnetfs
- system-config-printer
- zfs (zfsStable ,zfsUnstable)
- zfstools

--------

Result of `nixpkgs-review pr 138977` at 616690dc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libvirt_5_9_0

  187 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- arcan.all-wrapped
- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- arcan.xarcan
- autofs5
- ...

  38 packages built successfully:

- MIDIVisualizer
- ffmpeg-full (arcan.ffmpeg)
- corrscope
- easysnap
- enum4linux
- enum4linux-ng
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome.cheese
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- libgdata (gnome.libgdata)
- gnome.nautilus
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- gvfs (gnome2.gvfs)
- handbrake
- haskellPackages.libzfs
- imagination
- libsForQt5.kdenetwork-filesharing (libsForQt515.kdenetwork-filesharing ,plasma5Packages.kdenetwork-filesharing)
- libvirt
- partition-manager
- php74Extensions.smbclient
- php80Extensions.smbclient
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.pysmbc
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pysmbc
- rabbitvcs
- restream
- samba (samba4)
- sanoid
- smbnetfs
- system-config-printer
- zfs (zfsStable ,zfsUnstable)
- zfstools

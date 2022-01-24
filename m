From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] samba 4.15.1 -> 4.15.3
Date: Mon, 24 Jan 2022 09:12:15 +0000
Message-ID: <156219.r860659715@nixpkgs.nixlore.dev>
In-Reply-To: <156219@nixpkgs.nixlore.dev>
References: <156219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156219#pullrequestreview-860659715
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 156219` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- bareos
- gnome.gnome-documents
- libsForQt512.elisa
- libsForQt512.kdenetwork-filesharing
- libsForQt512.kdenlive
- libsForQt512.kio-extras
- libsForQt512.phonon-backend-vlc
- libsForQt512.soundkonverter
- libsForQt514.elisa
- libsForQt514.kdenetwork-filesharing
- libsForQt514.kdenlive
- libsForQt514.kio-extras
- libsForQt514.phonon-backend-vlc
- libsForQt514.soundkonverter
- terraform-full
- xmonad_log_applet

  3 packages failed to build:

- airwave
- calls
- obs-studio-plugins.obs-ndi

  219 packages built:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- arcan.all-wrapped
- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.ffmpeg
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- arcan.xarcan
- autofs5
- bubblemail
- ceph
- ceph-client
- ceph-csi
- chatty
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- citra
- clementine
- clementineUnfree
- collectd
- collectd-data
- corrscope
- diffoscope
- docker-machine-kvm
- docker-machine-kvm2
- dropbox-cli
- easysnap
- elementary-planner
- empathy
- enum4linux
- enum4linux-ng
- evolution
- evolution-data-server
- evolution-ews
- evolutionWithPlugins
- far2l
- feedreader
- folks
- gfbgraph
- gnome-online-accounts
- gnome-photos
- gnome-recipes
- gnome.cheese
- gnome.file-roller
- gnome.geary
- gnome.gnome-applets
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-calendar
- gnome.gnome-contacts
- gnome.gnome-control-center
- gnome.gnome-flashback
- gnome.gnome-initial-setup
- gnome.gnome-maps
- gnome.gnome-music
- gnome.gnome-notes
- gnome.gnome-online-miners
- gnome.gnome-panel
- gnome.gnome-session
- gnome.gnome-shell
- gnome.gnome-terminal
- gnome.gnome-todo
- gnome.gnome-tweaks
- gnome.gnome-user-share
- gnome.gvfs
- gnome.nautilus
- gnome.nautilus-python
- gnome.totem
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- grilo-plugins
- gvfs
- handbrake
- haruna
- imagination
- kgx
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-sftp
- libceph
- libgdata
- libguestfs
- libguestfs-with-appliance
- libsForQt5.elisa
- libsForQt5.kdenetwork-filesharing
- libsForQt5.kdenlive
- libsForQt5.kio-extras
- libsForQt5.phonon-backend-vlc
- libsForQt5.soundkonverter
- libvirt
- libvirt-glib
- libvlc
- libvmi
- libzapojit
- liquidsoap
- lutris
- lutris-free
- mailnagWithPlugins
- manim
- megaglest
- minikube
- minishift
- minitube
- mpd
- nixopsUnstable
- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.wlrobs
- ocamlPackages.ocaml_libvirt
- olive-editor
- openlpFull
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.extra-elementary-contracts
- pantheon.file-roller
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- partition-manager
- perl532Packages.SysVirt
- perl534Packages.SysVirt
- phosh
- php74Extensions.smbclient
- php80Extensions.smbclient
- pipelight
- playonlinux
- printrun
- pympress
- python38Packages.guestfs
- python38Packages.libvirt
- python38Packages.moderngl-window
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.pysmbc
- python38Packages.python-vlc
- python38Packages.pytmx
- python39Packages.guestfs
- python39Packages.libvirt
- python39Packages.moderngl-window
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pysmbc
- python39Packages.python-vlc
- python39Packages.pytmx
- q4wine
- qemu_full
- rabbitvcs
- reaper
- restream
- rubyPackages.ruby-libvirt
- rubyPackages_3_0.ruby-libvirt
- samba
- samba4Full
- sanoid
- shotwell
- smbnetfs
- sssd
- strawberry
- synology-drive
- system-config-printer
- terraform-providers.libvirt
- tracker-miners
- vagrant
- vimix-gtk-themes
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer
- virtlyst
- vlc
- webcamoid
- whitesur-gtk-theme
- wine (winePackages.stableFull)
- wine-staging (winePackages.stagingFull)
- wine64 (wine64Packages.stableFull)
- wine64Packages.stagingFull
- wine64Packages.unstableFull
- winePackages.unstableFull
- wineWowPackages.full (wineWowPackages.stableFull)
- wineWowPackages.stagingFull
- wineWowPackages.unstableFull
- zfs (zfsUnstable)
- zfstools

---

airwave because I couldn't build unfree input `vst-sdk`
obs-ndi because I couldn't build unfree input `ndi`

For `calls` it failed its check phase and nixpkgs-review didn't keep the log for me, I only have:
```session
builder for '/nix/store/98nr2ajzblxws7amfx5nzikma288g4dn-calls-0.3.1.drv' failed with exit code 1; last 10 log lines:
  
  
  Ok:                 6   
  Expected Fail:      0   
  Fail:               1   
  Unexpected Pass:    0   
  Skipped:            0   
  Timeout:            0  
```

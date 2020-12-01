From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: 4.12.6 -> 4.13.3
Date: Tue, 01 Dec 2020 08:55:32 +0000
Message-ID: <105486.c736322695@nixpkgs.nixlore.dev>
In-Reply-To: <105486@nixpkgs.nixlore.dev>
References: <105486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105486#issuecomment-736322695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105486` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- libsForQt512.elisa
- python37Packages.baselines
- python37Packages.rl-coach
- rabbitvcs
- xmonad_log_applet

  2 packages failed to build:

- obs-ndi
- python39Packages.pytmx

  153 packages built:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- atom
- atom-beta
- autofs5
- bubblemail
- calls
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- clementine
- clementineUnfree
- dropbox-cli
- elementary-planner
- empathy (gnome3.empathy)
- enum4linux
- evolution-data-server (gnome3.evolution-data-server ,gnome3.evolution_data_server)
- evolution-ews
- far2l
- feedreader
- ffmpeg-full
- folks (gnome3.folks)
- gfbgraph (gnome3.gfbgraph)
- gnome-online-accounts (gnome3.gnome-online-accounts ,gnome3.gnome_online_accounts)
- gnome-photos (gnome3.gnome-photos)
- gnome-recipes
- gvfs (gnome2.gvfs)
- gnome3.bijiben (gnome3.gnome-notes)
- gnome3.cheese
- gnome3.evolution
- gnome3.file-roller
- gnome3.geary
- gnome3.gnome-applets
- gnome3.gnome-boxes
- gnome3.gnome-calendar
- gnome3.gnome-contacts
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-flashback
- gnome3.gnome-initial-setup
- gnome3.gnome-maps
- gnome3.gnome-music
- gnome3.gnome-online-miners
- gnome3.gnome-panel
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-software
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-todo
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share
- grilo-plugins (gnome3.grilo-plugins)
- gnome3.gvfs
- libgdata (gnome3.libgdata)
- libzapojit (gnome3.libzapojit)
- gnome3.nautilus
- gnome3.nautilus-python
- gnome3.pomodoro
- shotwell (gnome3.shotwell)
- gnome3.totem
- tracker-miners (gnome3.tracker-miners)
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- handbrake
- hydron
- libsForQt5.elisa (kdeApplications.elisa ,libsForQt515.elisa)
- kdeApplications.kdenetwork-filesharing
- libsForQt5.kdenlive (kdeApplications.kdenlive ,libsForQt515.kdenlive)
- kdeApplications.kio-extras
- kodi
- kodi-gbm
- kodi-wayland
- kodiGBM
- kodiPlain (kodiPlugins.kodi)
- kodiPlainWayland
- kodiPlugins.inputstream-adaptive
- kodiPlugins.joystick
- kodiPlugins.kodi-platform
- kodiPlugins.pvr-hdhomerun
- kodiPlugins.pvr-hts
- kodiPlugins.pvr-iptvsimple
- kodiPlugins.steam-controller
- kodiPlugins.vfs-libarchive
- kodiPlugins.vfs-sftp
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc)
- libsForQt512.kdenlive
- libsForQt512.phonon-backend-vlc
- libsForQt514.elisa
- libsForQt514.kdenlive
- libsForQt514.phonon-backend-vlc
- libvlc
- liquidsoap
- lutris
- lutris-free
- mailnagWithPlugins
- manim
- megaglest
- minitube
- mpd
- obs-move-transition
- obs-studio
- obs-v4l2sink
- obs-wlrobs
- olive-editor
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- pipelight
- playonlinux
- printrun
- pympress
- python37Packages.gym
- python37Packages.moderngl-window
- python37Packages.pydub
- python37Packages.pyglet
- python37Packages.pysmbc
- python37Packages.python-vlc
- python37Packages.pytmx
- python37Packages.roboschool
- python38Packages.gym
- python38Packages.moderngl-window
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.pysmbc
- python38Packages.python-vlc
- python38Packages.pytmx
- python38Packages.roboschool
- python39Packages.gym
- python39Packages.moderngl-window
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pysmbc
- python39Packages.python-vlc
- python39Packages.roboschool
- samba (samba4)
- sambaFull (samba4Full)
- smbnetfs
- soundkonverter
- sssd
- strawberry
- system-config-printer
- tribler
- vlc (vlc_qt5)
- webcamoid
- wine (winePackages.full)
- wine-staging
- wineWowPackages.full
- winetricks

Both linux failures are unrelated.

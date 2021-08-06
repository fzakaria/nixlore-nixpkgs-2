From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.41 -> 0.42, iwd: 1.15 -> 1.16
Date: Fri, 06 Aug 2021 10:26:31 +0000
Message-ID: <132875.c894165367@nixpkgs.nixlore.dev>
In-Reply-To: <132875@nixpkgs.nixlore.dev>
References: <132875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132875#issuecomment-894165367
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132875` at 142c599d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- googleearth-pro
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_latest.xpadneo
- odpdown
- termplay

  1 package failed to build:

- gnokii <https://gist.github.com/88b9a82923cdb64199b8a7313d39048d>

  721 packages skipped due to time constraints:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alfis
- almanah
- anydesk
- apostrophe
- appgate-sdp
- aravis
- arc-theme
- areca
- ...

  81 packages built successfully:

- blueman
- bluez (bluez5)
- bluez-alsa
- brltty
- bt-fw-converter
- coretoppings
- cwiid
- ell
- gammu
- geoclue2
- gimx
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter334 (pantheon.mutter)
- networkmanagerapplet (gnome.networkmanagerapplet)
- gst_all_1.gst-plugins-bad
- haskellPackages.hcwiid
- iwd
- libcprime
- libnma
- libproxy
- qt5.qtconnectivity (libsForQt5.qtconnectivity ,qt515.qtconnectivity)
- qt514.qtconnectivity (libsForQt514.qtconnectivity)
- linuxPackages.xpadneo (linuxPackages_5_10.xpadneo)
- linuxPackages_4_14.xpadneo
- linuxPackages_4_19.xpadneo
- linuxPackages_4_4.xpadneo
- linuxPackages_4_9.xpadneo
- linuxPackages_5_12.xpadneo
- linuxPackages_5_13.xpadneo (linuxPackages_latest.xpadneo)
- linuxPackages_5_4.xpadneo
- linuxPackages_hardened.xpadneo
- linuxPackages_latest_hardened.xpadneo
- linuxPackages_lqx.xpadneo
- linuxPackages_testing_bcachefs.xpadneo
- linuxPackages_xanmod.xpadneo
- linuxPackages_zen.xpadneo
- modem-manager-gui
- networkmanager
- obex_data_server
- obexd
- obexfs
- obexftp
- ofono
- openobex
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-sound
- pantheon.wingpanel
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pipewire
- pulseaudio
- pulseaudio-modules-bt
- pulseaudioFull
- python38Packages.bleak
- python38Packages.ds4drv
- python38Packages.pybluez
- python39Packages.bleak
- python39Packages.ds4drv
- python39Packages.pybluez
- python39Packages.python-dbusmock
- redfang
- redshift
- sc-controller
- ubertooth
- urserver
- wiiuse
- xwiimote

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132875` at 142c599d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- easyeffects
- gtkd
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_testing_bcachefs.xpadneo
- obs-studio-plugins.obs-ndi
- odpdown
- pulseeffects-legacy
- spring
- springLobby
- termplay
- tilix

  1 package failed to build:

- gnokii <https://gist.github.com/d54d38c5de9a59b4102cbeddd7b93fbc>

  588 packages skipped due to time constraints:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alfis
- almanah
- apostrophe
- appgate-sdp
- aravis
- arc-theme
- arx-libertatis
- asciidoc-full
- ...

  75 packages built successfully:

- bluez (bluez5)
- bluez-alsa
- brltty
- bt-fw-converter
- coretoppings
- cwiid
- ell
- gammu
- geoclue2
- gimx
- gimx-afterglow
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter334 (pantheon.mutter)
- networkmanagerapplet (gnome.networkmanagerapplet)
- gst_all_1.gst-plugins-bad
- haskellPackages.hcwiid
- iwd
- libcprime
- libnma
- libproxy
- qt5.qtconnectivity (libsForQt5.qtconnectivity ,qt515.qtconnectivity)
- qt514.qtconnectivity (libsForQt514.qtconnectivity)
- linuxPackages.xpadneo (linuxPackages_5_10.xpadneo)
- linuxPackages_4_14.xpadneo
- linuxPackages_4_19.xpadneo
- linuxPackages_5_12.xpadneo
- linuxPackages_5_13.xpadneo (linuxPackages_latest.xpadneo)
- linuxPackages_5_4.xpadneo
- linuxPackages_hardened.xpadneo
- linuxPackages_latest_hardened.xpadneo
- linuxPackages_lqx.xpadneo
- linuxPackages_zen.xpadneo
- modem-manager-gui
- networkmanager
- obex_data_server
- obexd
- obexfs
- obexftp
- ofono
- openobex
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-sound
- pantheon.wingpanel
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pipewire
- pulseaudio
- pulseaudio-modules-bt
- pulseaudioFull
- python38Packages.bleak
- python38Packages.ds4drv
- python38Packages.pybluez
- python39Packages.bleak
- python39Packages.ds4drv
- python39Packages.pybluez
- python39Packages.python-dbusmock
- redshift
- sc-controller
- ubertooth
- wiiuse
- xwiimote

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

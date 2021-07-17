From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-desktop-schemas: support cross-compilation
Date: Sat, 17 Jul 2021 21:38:55 +0000
Message-ID: <130489.c881963220@nixpkgs.nixlore.dev>
In-Reply-To: <130489@nixpkgs.nixlore.dev>
References: <130489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130489#issuecomment-881963220
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130489` at f781c767 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  46 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- cassandra_2_1
- cassandra_2_2
- electron_3
- electron_4
- electron_5
- epsxe
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- googleearth-pro
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- invoice2data
- jboss
- keyfinder
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.virtualbox
- obinskit
- odpdown
- opentsdb
- pcsxr
- pdfdiff
- pig
- spark
- termplay
- tvheadend
- twinkle
- unicap
- unifi-video
- vdrPlugins.xineliboutput
- xpdf

  4224 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- OSCAR
- R
- Sylk
- abcl
- abiword
- adapta-gtk-theme
- adementary-theme
- ...

  59 packages built successfully:

- _1password-gui
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- appgate-sdp
- at-spi2-atk
- at-spi2-core
- azuredatastudio
- bitwig-studio (bitwig-studio4)
- bitwig-studio3
- bluejeans-gui
- cinnamon.bulky
- electron (electron_13)
- enpass
- exodus
- fsearch
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-session-ctl
- gsettings-desktop-schemas (gnome.gsettings-desktop-schemas)
- gtk3 (gnome.gtk ,gtk3-x11)
- gnome.zenity
- googleearth
- grapejuice
- gssdp
- gupnp
- gupnp-igd
- hubstaff
- icecat-bin
- imagination
- libappindicator (libappindicator-gtk3)
- libcanberra-gtk3
- libdbusmenu-gtk3
- libindicator (libindicator-gtk3)
- libnice
- libproxy
- libwnck
- networkmanager
- nice-dcv-client
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- postman
- rofi
- signumone-ks
- songrec
- stoken
- teams
- termius
- tonelib-gfx
- tonelib-jam
- tuna
- upwork
- vivaldi
- vmware-horizon-client
- vscode
- wrapGAppsHook
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)
- xsnow
- yandex-browser

--------

Result of `nixpkgs-review pr 130489` at f781c767 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  77 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- asymptote
- betaflight-configurator
- cassandra_2_1
- cassandra_2_2
- colmapWithCuda
- devede
- easyeffects
- electron_3
- electron_4
- electron_5
- emuflight-configurator
- exodus
- gmtk
- gnome_mplayer
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- gtkd
- impressive
- invoice2data
- isabelle
- jboss
- keyfinder
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_testing_bcachefs.akvcam
- luxcorerender
- mame
- obs-studio-plugins.obs-ndi
- odpdown
- openems
- opentsdb
- pcsxr
- pdfdiff
- pig
- poedit
- polymake
- processing
- pulseeffects-legacy
- python38Packages.cnvkit
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.foxdot
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.tensorflowWithCuda
- python39Packages.cnvkit
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.foxdot
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.tensorflowWithCuda
- qlandkartegt
- siril
- sonic-pi
- spark
- spotifywm
- spring
- springLobby
- termplay
- tilix
- tlaps
- tvheadend
- twinkle
- unicap
- xpdf

  3569 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- R
- abcl
- abiword
- adapta-gtk-theme
- adementary-theme
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- ...

  26 packages built successfully:

- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- appgate-sdp
- at-spi2-atk
- at-spi2-core
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-desktop (gnome.gnome_desktop)
- gnome.gnome-session-ctl
- gtk3 (gnome.gtk ,gtk3-x11)
- gssdp
- gupnp
- gupnp-igd
- icecat-bin
- libcanberra-gtk3
- libdbusmenu-gtk3
- libnice
- libproxy
- libwnck
- networkmanager
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- pantheon.granite
- stoken
- vscode
- vscode-with-extensions
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)

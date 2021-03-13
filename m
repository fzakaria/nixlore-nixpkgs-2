From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gupnp-igd: 0.2.5 -> 1.2.0
Date: Sat, 13 Mar 2021 13:05:08 +0000
Message-ID: <116118.c798343604@nixpkgs.nixlore.dev>
In-Reply-To: <116118@nixpkgs.nixlore.dev>
References: <116118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116118#issuecomment-798343604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116118` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

9 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- libsForQt512.dragon
- libsForQt512.kamoso
- libsForQt512.kdenlive
- libsForQt514.kdenlive
- openmodelica
- termplay
- xmonad_log_applet

  5 packages failed to build and already failed to build on hydra master:

- fractal: log was empty
- gnome-podcasts: log was empty
- gnunet-gtk: log was empty
- gtkd: log was empty
- tilix: log was empty

  9 packages failed to build and are new build failures:

- citrix_workspace: log was empty
- (citrix_workspace_21_01_0): log was empty
- citrix_workspace_20_04_0: log was empty
- citrix_workspace_20_06_0: log was empty
- citrix_workspace_20_09_0: log was empty
- citrix_workspace_20_10_0: log was empty
- citrix_workspace_20_12_0: log was empty
- ib-controller: log was empty
- luakit: log was empty

297 packages built:

- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- areca
- astroid
- audio-recorder
- aws-workspaces
- azureus
- balsa
- baresip
- birdfont
- bookworm
- brasero
- brasero-original
- bubblemail
- byzanz
- caerbannog
- calls
- cawbird
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- claws-mail-gtk3
- cog
- denemo
- dropbox-cli
- eclipse-mat
- eclipses.eclipse-committers
- eclipses.eclipse-cpp
- eclipses.eclipse-java
- eclipses.eclipse-modeling
- eclipses.eclipse-platform
- eclipses.eclipse-rcp
- eclipses.eclipse-rust
- eclipses.eclipse-scala-sdk
- eclipses.eclipse-sdk
- elementary-planner
- empathy (gnome3.empathy)
- enlightenment.rage
- eolie
- ephemeral
- epiphany (gnome3.epiphany)
- evince (gnome3.evince)
- evolution
- evolution-data-server (gnome3.evolution-data-server ,gnome3.evolution_data_server)
- evolution-ews
- evolutionWithPlugins
- farstream
- fcitx5-gtk
- fcitx5-with-addons
- feedreader
- feeds
- folks (gnome3.folks)
- formiko
- gajim
- gcompris
- gfbgraph (gnome3.gfbgraph)
- glade (gnome3.glade)
- glom
- gmrender-resurrect
- gnome-builder
- gnome-keysign
- gnome-network-displays
- gnome-online-accounts (gnome3.gnome-online-accounts ,gnome3.gnome_online_accounts)
- gnome-passwordsafe
- gnome-photos (gnome3.gnome-photos)
- gnome-recipes
- gnome-tour
- gnome3.bijiben (gnome3.gnome-notes)
- gnome3.cheese
- gnome3.devhelp
- gnome3.file-roller
- gnome3.geary
- gnome3.gnome-applets
- gnome3.gnome-boxes
- gnome3.gnome-calendar
- gnome3.gnome-clocks
- gnome3.gnome-contacts
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-flashback
- gnome3.gnome-initial-setup
- gnome3.gnome-maps
- gnome3.gnome-music
- gnome3.gnome-online-miners
- gnome3.gnome-panel
- gnome3.gnome-screenshot
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-software
- gnome3.gnome-sound-recorder
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-todo
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share
- grilo-plugins (gnome3.grilo-plugins)
- gnome3.gvfs
- libgdata (gnome3.libgdata)
- libgepub (gnome3.libgepub)
- libzapojit (gnome3.libzapojit)
- gnome3.nautilus
- gnome3.nautilus-python
- gnome3.polari
- gnome3.pomodoro
- gnome3.rygel
- gnome3.seahorse
- shotwell (gnome3.shotwell)
- gnome3.sushi
- gnome3.totem
- tracker-miners (gnome3.tracker-miners)
- webkitgtk (gnome3.webkitgtk)
- yelp (gnome3.yelp)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnucash
- gnvim
- gnvim-unwrapped
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- gthumb
- gtk4
- gupnp-igd
- haskellPackages.reflex-dom
- haskellPackages.webkit2gtk3-javascriptcore
- ipscan
- kicad-small
- kicad-unstable-small
- libhandy
- libnice
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-still
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- libsForQt5.dragon (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt5.telepathy (libsForQt515.telepathy ,plasma5Packages.telepathy)
- libsForQt512.phonon-backend-gstreamer
- libsForQt512.telepathy
- libsForQt514.dragon
- libsForQt514.kamoso
- libsForQt514.phonon-backend-gstreamer
- libsForQt514.telepathy
- liferea
- lispPackages.cl-webkit2
- lispPackages.nyxt
- lollypop
- lutris
- lutris-free
- lutris-unwrapped
- mailnag
- mailnagWithPlugins
- mapmap
- marker
- mate.atril
- mate.mate-user-guide
- mavproxy
- meteo
- midori-unwrapped
- mmex
- mopidy-iris
- mopidy-local
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-musicbox-webclient
- mopidy-scrobbler
- mopidy-somafm
- mopidy-soundcloud
- mopidy-spotify-tunigo
- mopidy-subidy
- mopidy-tunein
- mopidy-youtube
- nasc
- newsflash
- nheko
- notes-up
- nyxt
- odpdown
- onboard
- osmo
- pantheon.elementary-calendar
- pantheon.elementary-camera
- pantheon.elementary-capnet-assist
- pantheon.elementary-code
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-music
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.elementary-session-settings
- pantheon.elementary-videos
- pantheon.extra-elementary-contracts
- pantheon.notes-up
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- parlatype
- pdfpc
- picard
- pidgin
- pidgin-carbons
- pidgin-latex
- pidgin-mra
- pidgin-msn-pecan
- pidgin-opensteamworks
- pidgin-osd
- pidgin-otr
- pidgin-sipe
- pidgin-skypeweb
- pidgin-window-merge
- pidgin-xmpp-receipts
- pipelight
- pithos
- pitivi
- playonlinux
- portfolio
- pragha
- printrun
- pulseeffects-legacy
- pulseeffects-pw
- purple-discord
- purple-facebook
- purple-hangouts
- purple-lurch
- purple-matrix
- purple-plugin-pack
- purple-slack
- purple-vk-plugin
- purple-xmpp-http-upload
- python38Packages.kicad
- python38Packages.kivy
- python38Packages.wxPython_4_0
- python38Packages.wxPython_4_1
- python39Packages.kicad
- python39Packages.kivy
- python39Packages.wxPython_4_0
- python39Packages.wxPython_4_1
- pytrainer
- qgroundcontrol
- qt-video-wlr
- quilter
- quisk
- quodlibet
- quodlibet-full
- quodlibet-without-gst-plugins
- quodlibet-xine
- quodlibet-xine-full
- qutebrowser
- radiotray-ng
- rednotebook
- remmina
- run-scaled
- sayonara
- setzer
- shortwave
- skype4pidgin
- sound-juicer
- sparkleshare
- subtitleeditor
- surf
- surf-display
- swt
- swt_jdk8
- tangram
- telegram-purple
- telepathy-farstream
- telepathy-gabble
- telepathy-haze
- tootle
- toxprpl
- tunefish
- tuxguitar
- ulauncher
- unoconv
- vala-language-server
- vimb-unwrapped
- vocal
- vokoscreen-ng
- vuze
- webkit2-sharp
- xfce.parole
- xiphos
- xplayer
- xpra
- yaxg

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

adapta-gtk-theme:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/data/themes/adapta/default.nix:45:5:
```
   |
45 |     license = with licenses; [ gpl2 cc-by-sa-30 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

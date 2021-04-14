From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geoclue2: Use our own mozilla API key
Date: Wed, 14 Apr 2021 17:40:19 +0000
Message-ID: <119383.c819697775@nixpkgs.nixlore.dev>
In-Reply-To: <119383@nixpkgs.nixlore.dev>
References: <119383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119383#issuecomment-819697775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119383` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- openmodelica
- xmonad_log_applet

  2 packages failed to build and already failed to build on hydra master:

- notes-up: log was empty
- pantheon.notes-up: log was empty

  8 packages failed to build and are new build failures:

- citrix_workspace: log was empty
- (citrix_workspace_21_03_0): log was empty
- citrix_workspace_20_04_0: log was empty
- citrix_workspace_20_06_0: log was empty
- citrix_workspace_20_09_0: log was empty
- citrix_workspace_20_10_0: log was empty
- citrix_workspace_20_12_0: log was empty
- citrix_workspace_21_01_0: log was empty

224 packages built:

- adapta-gtk-theme
- almanah
- apostrophe
- areca
- astroid
- aws-workspaces
- azureus
- balsa
- banking
- birdfont
- bookworm
- bubblemail
- caerbannog
- calls
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- claws-mail-gtk3
- clight
- cog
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
- eolie
- ephemeral
- epiphany (gnome3.epiphany)
- evolution
- evolution-data-server (gnome3.evolution-data-server ,gnome3.evolution_data_server)
- evolution-ews
- evolutionWithPlugins
- feedreader
- foliate
- folks (gnome3.folks)
- font-manager
- formiko
- gammastep
- geoclue2
- gfbgraph (gnome3.gfbgraph)
- giara
- glade (gnome3.glade)
- gnome-builder
- gnome-feeds
- gnome-online-accounts (gnome3.gnome-online-accounts ,gnome3.gnome_online_accounts)
- gnome-passwordsafe
- gnome-photos (gnome3.gnome-photos)
- gnome-recipes
- gnome-tour
- gnome-usage (gnome3.gnome-usage)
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
- gnome3.gnome-disk-utility
- gnome3.gnome-flashback
- gnome3.gnome-initial-setup
- gnome3.gnome-maps
- gnome3.gnome-music
- gnome3.gnome-online-miners
- gnome3.gnome-panel
- gnome3.gnome-screenshot
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-settings-daemon (gnome3.gnome_settings_daemon)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-software
- gnome3.gnome-sound-recorder
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-todo
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share
- gnome3.gnome-weather
- gnome3.gpaste
- grilo-plugins (gnome3.grilo-plugins)
- gnome3.gvfs
- libgdata (gnome3.libgdata)
- libgepub (gnome3.libgepub)
- libzapojit (gnome3.libzapojit)
- gnome3.mutter
- pantheon.mutter (gnome3.mutter334)
- gnome3.nautilus
- gnome3.nautilus-python
- gnome3.polari
- gnome3.pomodoro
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
- gnomeExtensions.system-monitor
- gnucash
- gnvim
- gnvim-unwrapped
- gthumb
- haskellPackages.reflex-dom
- haskellPackages.webkit2gtk3-javascriptcore
- ipscan
- kgx
- kicad-small
- kicad-unstable-small
- kooha
- libhandy
- liferea
- lispPackages.cl-webkit2
- lispPackages.nyxt
- lollypop
- luakit
- lutris
- lutris-free
- lutris-unwrapped
- mailnagWithPlugins
- marker
- mate.atril
- mate.mate-user-guide
- mavproxy
- metadata-cleaner
- meteo
- midori-unwrapped
- mmex
- monitor
- nasc
- newsflash
- nyxt
- onboard
- osmo
- pantheon.elementary-calendar
- pantheon.elementary-capnet-assist
- pantheon.elementary-code
- pantheon.elementary-dpms-helper
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.elementary-session-settings
- pantheon.elementary-settings-daemon
- pantheon.extra-elementary-contracts
- pantheon.gala
- pantheon.pantheon-agent-geoclue2
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- pdfpc
- pika-backup
- playonlinux
- portfolio
- portfolio-filemanager
- printrun
- python38Packages.kicad
- python38Packages.wxPython_4_0
- python38Packages.wxPython_4_1
- python39Packages.kicad
- python39Packages.wxPython_4_0
- python39Packages.wxPython_4_1
- pytrainer
- quilter
- quisk
- quodlibet
- quodlibet-full
- quodlibet-without-gst-plugins
- quodlibet-xine
- quodlibet-xine-full
- rednotebook
- redshift
- redshift-plasma-applet
- redshift-wlr
- remmina
- setzer
- sparkleshare
- surf
- surf-display
- swt
- swt_jdk8
- tangram
- tootle
- tunefish
- tuxguitar
- ulauncher
- vala-language-server
- viking
- vimb-unwrapped
- vocal
- vuze
- webkit2-sharp
- whatsapp-for-linux
- xdg-desktop-portal
- xdg-desktop-portal-gtk
- xiphos

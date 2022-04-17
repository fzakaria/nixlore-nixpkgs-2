From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] webkitgtk: disable hardware acceleration
Date: Sun, 17 Apr 2022 19:21:38 +0000
Message-ID: <169058.c1100935656@nixpkgs.nixlore.dev>
In-Reply-To: <169058@nixpkgs.nixlore.dev>
References: <169058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169058#issuecomment-1100935656
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169058` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gnome.gnome-documents
- xmonad_log_applet

  16 packages failed to build:

- citrix_workspace (citrix_workspace_21_09_0)
- citrix_workspace_20_04_0
- citrix_workspace_20_06_0
- citrix_workspace_20_09_0
- citrix_workspace_20_10_0
- citrix_workspace_20_12_0
- citrix_workspace_21_01_0
- citrix_workspace_21_03_0
- citrix_workspace_21_06_0
- citrix_workspace_21_08_0
- quodlibet
- quodlibet-full
- quodlibet-without-gst-plugins
- quodlibet-xine
- quodlibet-xine-full
- xiphos

  198 packages built:

- ChowKick
- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- astroid
- aws-workspaces
- balsa
- bespokesynth
- birdfont
- bookworm
- bubblemail
- calls
- chatty
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- claws-mail
- cog
- dbeaver
- dropbox-cli
- eclipse-mat
- eclipses.eclipse-committers
- eclipses.eclipse-cpp
- eclipses.eclipse-java
- eclipses.eclipse-jee
- eclipses.eclipse-modeling
- eclipses.eclipse-platform
- eclipses.eclipse-rcp
- eclipses.eclipse-scala-sdk
- eclipses.eclipse-sdk
- elementary-planner
- empathy (gnome.empathy)
- eolie
- ephemeral
- epiphany (gnome.epiphany)
- evolution
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- evolution-ews
- evolutionWithPlugins
- feedreader
- foliate
- folks (gnome.folks)
- font-manager
- formiko
- gfbgraph (gnome.gfbgraph)
- giara
- glade (gnome.glade)
- gnome-builder
- gnome-feeds
- gnome-inform7
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome-photos (gnome.gnome-photos)
- gnome-recipes
- gnome.bijiben (gnome.gnome-notes)
- gnome.cheese
- gnome.devhelp
- gnome.file-roller
- gnome.geary
- gnome.gnome-applets
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-calendar
- gnome.gnome-contacts
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-flashback
- gnome.gnome-initial-setup
- gnome.gnome-maps
- gnome.gnome-music
- gnome.gnome-online-miners
- gnome.gnome-panel
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-todo
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- gnome.gvfs
- libgdata (gnome.libgdata)
- libgepub (gnome.libgepub)
- libzapojit (gnome.libzapojit)
- gnome.nautilus
- gnome.nautilus-python
- gnome.polari
- shotwell (gnome.shotwell)
- gnome.sushi
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- webkitgtk (gnome.webkitgtk)
- yelp (gnome.yelp)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnucash
- gnunet-gtk
- gnvim
- gnvim-unwrapped
- gthumb
- haskellPackages.ghcjs-dom-hello
- haskellPackages.gi-javascriptcore
- haskellPackages.gi-webkit2
- haskellPackages.gi-webkit2webextension
- haskellPackages.jsaddle-webkit2gtk
- haskellPackages.reflex-dom
- haskellPackages.reflex-dom-fragment-shader-canvas
- haskellPackages.reflex-localize-dom
- haskellPackages.webkit2gtk3-javascriptcore
- jami-client-gnome
- kgx
- kicad-small
- kicad-unstable-small
- kotatogram-desktop
- liferea
- lispPackages.cl-webkit2
- lispPackages.nyxt
- luakit
- lutris
- lutris-free
- lutris-unwrapped
- mailnagWithPlugins
- marker
- mate.atril
- mate.mate-user-guide
- mavproxy
- meteo
- midori-unwrapped
- mmex
- nasc
- newsflash
- notes-up
- nyxt
- onboard
- osmo
- pantheon.elementary-calendar
- pantheon.elementary-capnet-assist
- pantheon.elementary-code
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-mail
- pantheon.elementary-photos
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.epiphany
- pantheon.extra-elementary-contracts
- pantheon.file-roller
- pantheon.notes-up
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- pdfpc
- phosh
- playonlinux
- poedit
- portfolio
- printrun
- protonvpn-gui
- python38Packages.humblewx
- python38Packages.kicad
- python38Packages.wxPython_4_0
- python38Packages.wxPython_4_1
- python39Packages.humblewx
- python39Packages.kicad
- python39Packages.wxPython_4_0
- python39Packages.wxPython_4_1
- pytrainer
- quisk
- rednotebook
- remmina
- rymcast
- setzer
- skytemple
- sparkleshare
- surf
- surf-display
- synology-drive
- tangram
- tdesktop
- thiefmd
- timeline
- tonelib-zoom
- tunefish
- ulauncher
- vala-language-server
- vimb-unwrapped
- vimix-gtk-themes
- vocal
- webkit2-sharp
- webkitgtk_4_1
- whatsapp-for-linux
- whitesur-gtk-theme
- wike

From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] atkmm, cairomm, glibmm, pangomm: bump and rename
Date: Fri, 10 Sep 2021 04:58:40 +0000
Message-ID: <136893.c916631379@nixpkgs.nixlore.dev>
In-Reply-To: <136893@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893#issuecomment-916631379
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136893` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- gnome.gnome-documents
- jucipp
- synfigstudio
- webbrowser
- xfce.xfce4-hardware-monitor-plugin
- xfce.xfce4_hardware_monitor_plugin

  43 packages failed to build:

- adapta-gtk-theme
- ardour_5
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- btrbk
- chrome-gnome-shell
- cinnamon.cinnamon-screensaver
- clevis
- collectd
- collectd-data
- disorderfs
- emojione
- gigedit
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- rep (kakounePlugins.rep)
- koboredux
- kotatogram-desktop
- luksmeta
- pantheon.elementary-session-settings
- pdfchain
- phosh
- photoflow
- python38Packages.diagrams
- python38Packages.graph-tool
- python39Packages.diagrams
- shotcut
- spring
- springLobby
- tang
- tdesktop
- tuxguitar
- udiskie
- vimix-gtk-themes
- whatsapp-for-linux
- whitesur-gtk-theme

  148 packages built:

- adriconf
- ahoviewer
- aj-snapshot
- ams-lv2
- arc-theme
- ardour
- artyFX
- arx-libertatis
- atkmm (atkmm_1_6 ,gnome2.atkmm_1_6)
- atkmm_2_36
- audiality2
- bibata-cursors
- bibata-cursors-translucent
- bibata-extra-cursors
- blueberry
- bombono
- cairomm (cairomm_1_0)
- capitaine-cursors
- carla
- cherrytree
- cinnamon.iso-flags-png-320x420
- cinnamon.iso-flags-svg
- dablin
- dblatexFull
- easyeffects
- eq10q
- faust2jack
- faust2jaqt
- faustPhysicalModeling
- faustStk
- ffado (libffado)
- fim
- flowblade
- fme
- fmsynth
- gImageReader
- ganv
- giada
- glibmm (glibmm_2_4 ,gnome2.glibmm_2_4)
- glom
- gnome.gnome-system-monitor
- gtkmm3 (gnome.gtkmm)
- gtksourceviewmm (gnome.gtksourceviewmm)
- nemiver (gnome.nemiver)
- orca (gnome.orca)
- gtkmm2 (gnome2.gtkmm)
- gnome2.libglademm
- gnome2.libgnomecanvasmm
- pangomm (gnome2.pangomm_1_4 ,pangomm_1_4)
- gobby
- goocanvasmm2
- gparted
- gsmartcontrol
- gst_all_1.gstreamermm
- gtkmm4
- gtksourceviewmm4
- gtkspellmm
- guitarix
- horizon-eda
- infamousPlugins
- ingen
- inkscape
- inkscape-extensions.applytransforms
- inkscape-with-extensions
- iso-flags
- jack1
- jack2
- jackmix_jack1
- jstest-gtk
- k3d
- koboredux-free
- libgdamm
- libsigrok
- libsigrok_0_3
- libxmlxx
- libxmlxx3
- lightspark
- littlegptracker
- lsp-plugins
- ltc-tools
- luppp
- lv2-cpp-tools
- lvtk
- lxpanel
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mapmap
- mate.mate-system-monitor
- mate.mate-utils
- mlt
- mojave-gtk-theme
- mooSpace
- nextcloud-client
- nitrogen
- numix-cursor-theme
- numix-solarized-gtk-theme
- nwg-launchers
- obs-studio-plugins.obs-gstreamer
- octavePackages.audio
- open-vm-tools
- pangomm_2_48
- paprefs
- patchage
- pavucontrol
- pcb2gcode
- pdfslicer
- performous
- plata-theme
- pop-gtk-theme
- pulseeffects-legacy
- pulseview
- purple-mm-sms
- python38Packages.inkex
- python38Packages.mlt
- python39Packages.graph-tool
- python39Packages.inkex
- python39Packages.mlt
- radiotray-ng
- rawtherapee
- rhvoice
- seq24
- sigrok-cli
- solvespace
- sonic-pi
- sorcer
- soundtracker
- subtitleeditor
- tambura
- tetraproc
- timekeeper
- utsushi
- vocproc
- waybar
- wayfire
- wayfirePlugins.wf-shell (wayfireApplications-unwrapped.wayfirePlugins.wf-shell)
- wayfireApplications-unwrapped.wcm
- wcm
- webcamoid
- workrave
- wpa_supplicant_gui

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xkbcomp: 1.4.4 -> 1.4.5
Date: Fri, 19 Mar 2021 08:46:56 +0000
Message-ID: <116699.c802659252@nixpkgs.nixlore.dev>
In-Reply-To: <116699@nixpkgs.nixlore.dev>
References: <116699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116699#issuecomment-802659252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116699` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

49 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- libsForQt512.discover
- libsForQt512.kde-cli-tools
- libsForQt512.kdeplasma-addons
- libsForQt512.khotkeys
- libsForQt512.kinfocenter
- libsForQt512.kmenuedit
- libsForQt512.krohnkite
- libsForQt512.kwin
- libsForQt512.kwin-dynamic-workspaces
- libsForQt512.kwin-tiling
- libsForQt512.parachute
- libsForQt512.plasma-browser-integration
- libsForQt512.plasma-desktop
- libsForQt512.plasma-disks
- libsForQt512.plasma-workspace
- libsForQt512.powerdevil
- libsForQt512.systemsettings
- libsForQt514.discover
- libsForQt514.kde-cli-tools
- libsForQt514.kdeplasma-addons
- libsForQt514.khotkeys
- libsForQt514.kinfocenter
- libsForQt514.kmenuedit
- libsForQt514.krohnkite
- libsForQt514.kwin
- libsForQt514.kwin-dynamic-workspaces
- libsForQt514.kwin-tiling
- libsForQt514.parachute
- libsForQt514.plasma-browser-integration
- libsForQt514.plasma-desktop
- libsForQt514.plasma-disks
- libsForQt514.plasma-workspace
- libsForQt514.powerdevil
- libsForQt514.systemsettings
- vimiv
- xmonad_log_applet
- xorg.xf86videoark
- xorg.xf86videogeode
- xorg.xf86videoglide
- xorg.xf86videoi128
- xorg.xf86videonewport
- xorg.xf86videos3virge
- xorg.xf86videosavage
- xorg.xf86videotga
- xorg.xf86videov4l
- xorg.xf86videovoodoo
- xorg.xf86videowsfb

  5 packages failed to build and already failed to build on hydra master:

- coq_8_13: log was empty
- gnunet-gtk: log was empty
- jucipp: log was empty
- pantheon.appcenter: log was empty
- xorg.xf86videoopenchrome: log was empty

  329 packages failed to build and are new build failures:

- adapta-gtk-theme: log was empty
- akira-unstable: log was empty
- almanah: log was empty
- amtk: log was empty
- apostrophe: log was empty
- autokey: log was empty
- balsa: log was empty
- bamf: log was empty
- blueberry: log was empty
- bottles: log was empty
- caerbannog: log was empty
- caffeine-ng: log was empty
- calls: log was empty
- chrome-gnome-shell: log was empty
- cinnamon.cinnamon-common: log was empty
- cinnamon.cinnamon-control-center: log was empty
- cinnamon.cinnamon-gsettings-overrides: log was empty
- cinnamon.cinnamon-screensaver: log was empty
- cinnamon.cinnamon-session: log was empty
- cinnamon.cinnamon-settings-daemon: log was empty
- cinnamon.cjs: log was empty
- cinnamon.nemo: log was empty
- cinnamon.warpinator: log was empty
- cinnamon.xapps: log was empty
- cinnamon.xviewer: log was empty
- compcert: log was empty
- contrast: log was empty
- coqPackages.contribs.zorns-lemma: log was empty
- coq_8_10: log was empty
- coq_8_11: log was empty
- coq_8_12: log was empty
- deja-dup: log was empty
- denemo: log was empty
- dockbarx: log was empty
- eolie: log was empty
- ephemeral: log was empty
- epiphany: log was empty
- (gnome3.epiphany): log was empty
- feeds: log was empty
- flatpak: log was empty
- flatpak-builder: log was empty
- flent: log was empty
- formiko: log was empty
- fractal: log was empty
- framac: log was empty
- gImageReader: log was empty
- gajim: log was empty
- geis: log was empty
- genxword: log was empty
- girara: log was empty
- gitg: log was empty
- (gnome3.gitg): log was empty
- gjs: log was empty
- (gnome3.gjs): log was empty
- glade: log was empty
- (gnome3.glade): log was empty
- glom: log was empty
- gnome-builder: log was empty
- gnome-latex: log was empty
- gnome-passwordsafe: log was empty
- gnome-photos: log was empty
- (gnome3.gnome-photos): log was empty
- gnome-podcasts: log was empty
- gnome-tour: log was empty
- gnome3.accerciser: log was empty
- gnome3.anjuta: log was empty
- gnome3.bijiben: log was empty
- (gnome3.gnome-notes): log was empty
- gnome3.caribou: log was empty
- gnome3.devhelp: log was empty
- gnome3.gdm: log was empty
- gnome3.geary: log was empty
- gnome3.gedit: log was empty
- gnome3.gnome-applets: log was empty
- gnome3.gnome-boxes: log was empty
- gnome3.gnome-calculator: log was empty
- gnome3.gnome-calendar: log was empty
- gnome3.gnome-characters: log was empty
- gnome3.gnome-clocks: log was empty
- gnome3.gnome-contacts: log was empty
- gnome3.gnome-control-center: log was empty
- (gnome3.gnome_control_center): log was empty
- gnome3.gnome-disk-utility: log was empty
- gnome3.gnome-flashback: log was empty
- gnome3.gnome-initial-setup: log was empty
- gnome3.gnome-maps: log was empty
- gnome3.gnome-music: log was empty
- gnome3.gnome-panel: log was empty
- gnome3.gnome-screenshot: log was empty
- gnome3.gnome-session: log was empty
- (gnome3.gnome_session): log was empty
- gnome3.gnome-settings-daemon: log was empty
- (gnome3.gnome_settings_daemon): log was empty
- gnome3.gnome-shell: log was empty
- (gnome3.gnome_shell): log was empty
- gnome3.gnome-software: log was empty
- gnome3.gnome-sound-recorder: log was empty
- gnome3.gnome-terminal: log was empty
- (gnome3.gnome_terminal): log was empty
- gnome3.gnome-tweaks: log was empty
- (gnome3.gnome-tweak-tool): log was empty
- gnome3.gnome-weather: log was empty
- gnome3.gpaste: log was empty
- gtksourceview: log was empty
- (gnome3.gtksourceview: log was empty
- ,gtksourceview3: log was empty
- ,xfce.gtksourceview): log was empty
- gtksourceview4: log was empty
- (gnome3.gtksourceview4): log was empty
- gtksourceviewmm: log was empty
- (gnome3.gtksourceviewmm): log was empty
- libdazzle: log was empty
- (gnome3.libdazzle): log was empty
- libgnomekbd: log was empty
- (gnome3.libgnomekbd): log was empty
- meld: log was empty
- (gnome3.meld): log was empty
- gnome3.mutter: log was empty
- pantheon.mutter: log was empty
- (gnome3.mutter334): log was empty
- nemiver: log was empty
- (gnome3.nemiver): log was empty
- orca: log was empty
- (gnome3.orca): log was empty
- gnome3.polari: log was empty
- gnome3.pomodoro: log was empty
- gnome3.seahorse: log was empty
- gnome3.sushi: log was empty
- gnomeExtensions.drop-down-terminal: log was empty
- gnomeExtensions.easyScreenCast: log was empty
- gnomeExtensions.gsconnect: log was empty
- gnomeExtensions.night-theme-switcher: log was empty
- gnomeExtensions.system-monitor: log was empty
- gobby: log was empty
- gretl: log was empty
- gscan2pdf: log was empty
- gtg: log was empty
- gtkd: log was empty
- gtkpod: log was empty
- gtksourceviewmm4: log was empty
- gtranslator: log was empty
- gummi: log was empty
- gupnp-tools: log was empty
- gxkb: log was empty
- haskellPackages.gi-gtksource: log was empty
- haskellPackages.gi-ostree: log was empty
- herbstluftwm: log was empty
- i3-layout-manager: log was empty
- ib-controller: log was empty
- kdev-php: log was empty
- kdev-python: log was empty
- kdevelop: log was empty
- kdevelop-unwrapped: log was empty
- kgx: log was empty
- kmymoney: log was empty
- libhandy: log was empty
- libhandy_0: log was empty
- libsForQt5.discover: log was empty
- (libsForQt515.discover: log was empty
- ,plasma5Packages.discover): log was empty
- libsForQt5.kde-cli-tools: log was empty
- (libsForQt515.kde-cli-tools: log was empty
- ,plasma5Packages.kde-cli-tools): log was empty
- libsForQt5.kdeplasma-addons: log was empty
- (libsForQt515.kdeplasma-addons: log was empty
- ,plasma5Packages.kdeplasma-addons): log was empty
- libsForQt5.khotkeys: log was empty
- (libsForQt515.khotkeys: log was empty
- ,plasma5Packages.khotkeys): log was empty
- libsForQt5.kinfocenter: log was empty
- (libsForQt515.kinfocenter: log was empty
- ,plasma5Packages.kinfocenter): log was empty
- libsForQt5.kmenuedit: log was empty
- (libsForQt515.kmenuedit: log was empty
- ,plasma5Packages.kmenuedit): log was empty
- libsForQt5.krohnkite: log was empty
- (libsForQt515.krohnkite: log was empty
- ,plasma5Packages.krohnkite): log was empty
- libsForQt5.kwin: log was empty
- (libsForQt515.kwin: log was empty
- ,plasma5Packages.kwin): log was empty
- libsForQt5.kwin-dynamic-workspaces: log was empty
- (libsForQt515.kwin-dynamic-workspaces: log was empty
- ,plasma5Packages.kwin-dynamic-workspaces): log was empty
- libsForQt5.kwin-tiling: log was empty
- (libsForQt515.kwin-tiling: log was empty
- ,plasma5Packages.kwin-tiling): log was empty
- libsForQt5.parachute: log was empty
- (libsForQt515.parachute: log was empty
- ,plasma5Packages.parachute): log was empty
- libsForQt5.plasma-browser-integration: log was empty
- (libsForQt515.plasma-browser-integration: log was empty
- ,plasma5Packages.plasma-browser-integration): log was empty
- libsForQt5.plasma-desktop: log was empty
- (libsForQt515.plasma-desktop: log was empty
- ,plasma5Packages.plasma-desktop): log was empty
- libsForQt5.plasma-disks: log was empty
- (libsForQt515.plasma-disks: log was empty
- ,plasma5Packages.plasma-disks): log was empty
- libsForQt5.plasma-workspace: log was empty
- (libsForQt515.plasma-workspace: log was empty
- ,plasma5Packages.plasma-workspace): log was empty
- libsForQt5.powerdevil: log was empty
- (libsForQt515.powerdevil: log was empty
- ,plasma5Packages.powerdevil): log was empty
- libsForQt5.systemsettings: log was empty
- (libsForQt515.systemsettings: log was empty
- ,plasma5Packages.systemsettings): log was empty
- lightdm: log was empty
- lightdm-enso-os-greeter: log was empty
- lightdm-mini-greeter: log was empty
- lightdm-tiny-greeter: log was empty
- lightdm_gtk_greeter: log was empty
- lightdm_qt: log was empty
- lollypop: log was empty
- lutris: log was empty
- lutris-free: log was empty
- lutris-unwrapped: log was empty
- lxqt.lxqt-config: log was empty
- malcontent-ui: log was empty
- marker: log was empty
- mate.libmatekbd: log was empty
- mate.marco: log was empty
- mate.mate-applets: log was empty
- mate.mate-control-center: log was empty
- mate.mate-settings-daemon: log was empty
- mate.mate-tweak: log was empty
- mate.pluma: log was empty
- minder: log was empty
- minishift: log was empty
- monitor: log was empty
- nasc: log was empty
- newsflash: log was empty
- notejot: log was empty
- notes-up: log was empty
- ocaml-top: log was empty
- ostree: log was empty
- pa_applet: log was empty
- pantheon.elementary-code: log was empty
- pantheon.elementary-dock: log was empty
- pantheon.elementary-dpms-helper: log was empty
- pantheon.elementary-files: log was empty
- pantheon.elementary-greeter: log was empty
- pantheon.elementary-gsettings-schemas: log was empty
- pantheon.elementary-onboarding: log was empty
- pantheon.elementary-session-settings: log was empty
- pantheon.elementary-settings-daemon: log was empty
- pantheon.gala: log was empty
- pantheon.notes-up: log was empty
- pantheon.sideload: log was empty
- pantheon.switchboard-plug-keyboard: log was empty
- pantheon.switchboard-plug-mouse-touchpad: log was empty
- pantheon.switchboard-plug-pantheon-shell: log was empty
- pantheon.switchboard-plug-power: log was empty
- pantheon.switchboard-with-plugs: log was empty
- pantheon.wingpanel: log was empty
- pantheon.wingpanel-applications-menu: log was empty
- pantheon.wingpanel-indicator-bluetooth: log was empty
- pantheon.wingpanel-indicator-datetime: log was empty
- pantheon.wingpanel-indicator-keyboard: log was empty
- pantheon.wingpanel-indicator-network: log was empty
- pantheon.wingpanel-indicator-nightlight: log was empty
- pantheon.wingpanel-indicator-notifications: log was empty
- pantheon.wingpanel-indicator-power: log was empty
- pantheon.wingpanel-indicator-session: log was empty
- pantheon.wingpanel-indicator-sound: log was empty
- pantheon.wingpanel-with-indicators: log was empty
- paperwork: log was empty
- perl530Packages.Gtk3ImageView: log was empty
- perl532Packages.Gtk3ImageView: log was empty
- pika-backup: log was empty
- ping: log was empty
- plank: log was empty
- plata-theme: log was empty
- plover.dev: log was empty
- plover.stable: log was empty
- pspp: log was empty
- python38Packages.dogtail: log was empty
- python38Packages.liblarch: log was empty
- python38Packages.nipype: log was empty
- python38Packages.xapp: log was empty
- python39Packages.dogtail: log was empty
- python39Packages.liblarch: log was empty
- python39Packages.nipype: log was empty
- python39Packages.xapp: log was empty
- pytrainer: log was empty
- quilter: log was empty
- quodlibet: log was empty
- quodlibet-full: log was empty
- quodlibet-without-gst-plugins: log was empty
- quodlibet-xine: log was empty
- quodlibet-xine-full: log was empty
- rabbitvcs: log was empty
- rednotebook: log was empty
- rpm-ostree: log was empty
- run-scaled: log was empty
- safeeyes: log was empty
- satallax: log was empty
- sequeler: log was empty
- setzer: log was empty
- shortwave: log was empty
- snapper-gui: log was empty
- sysprof: log was empty
- tangram: log was empty
- tepl: log was empty
- tilix: log was empty
- tootle: log was empty
- touchegg: log was empty
- turbovnc: log was empty
- vala-language-server: log was empty
- virt-manager: log was empty
- wacomtablet: log was empty
- weston: log was empty
- why3: log was empty
- x2goclient: log was empty
- xdg-desktop-portal: log was empty
- xdg-desktop-portal-gtk: log was empty
- xed-editor: log was empty
- xfce.mousepad: log was empty
- xfce.xfce4-dockbarx-plugin: log was empty
- (xfce.xfce4_dockbarx_plugin): log was empty
- xfce.xfce4settings: log was empty
- (xfce.xfce4-settings): log was empty
- xfce.xfce4-xkb-plugin: log was empty
- (xfce.xfce4_xkb_plugin): log was empty
- xpad: log was empty
- xplayer: log was empty
- xpra: log was empty
- zathura: log was empty

110 packages built:

- autotiling
- bonzomatic
- bumblebee
- cage
- cagebreak
- crowbar
- dwl
- eql
- flashfocus
- frame
- grail
- i3
- i3-balance-workspace
- i3-gaps
- i3-resurrect
- i3-wk-switch
- i3altlayout
- jellyfin-mpv-shim
- labwc
- libxklavier
- neap
- nx-libs
- perl530Packages.OpenGL
- perl530Packages.PDL
- perl532Packages.OpenGL
- perl532Packages.PDL
- polybarFull
- powerline (python38Packages.powerline)
- python38Packages.ewmh
- python38Packages.i3ipc
- python38Packages.py3status
- python38Packages.pynput
- python38Packages.pystray
- python38Packages.pywebview
- ueberzug (python38Packages.ueberzug)
- python38Packages.xlib
- python38Packages.xvfbwrapper
- python39Packages.ewmh
- python39Packages.i3ipc
- python39Packages.powerline
- python39Packages.py3status
- python39Packages.pynput
- python39Packages.pystray
- python39Packages.pywebview
- python39Packages.ueberzug
- python39Packages.xlib
- python39Packages.xvfbwrapper
- raiseorlaunch
- remarkable-mouse
- selinux-sandbox
- slic3r
- sway-contrib.inactive-windows-transparency
- tigervnc
- vdrPlugins.vaapidevice
- wio
- x11docker
- x2goserver
- xdummy
- xf86_input_cmt
- xf86_input_wacom
- xf86_video_nested
- xkb-switch-i3
- xkeysnail
- xorg.xf86inputevdev
- xorg.xf86inputjoystick
- xorg.xf86inputkeyboard
- xorg.xf86inputlibinput
- xorg.xf86inputmouse
- xorg.xf86inputsynaptics
- xorg.xf86inputvmmouse
- xorg.xf86inputvoid
- xorg.xf86videoamdgpu
- xorg.xf86videoapm
- xorg.xf86videoast
- xorg.xf86videoati
- xorg.xf86videochips
- xorg.xf86videocirrus
- xorg.xf86videodummy
- xorg.xf86videofbdev
- xorg.xf86videoglint
- xorg.xf86videoi740
- xorg.xf86videointel
- xorg.xf86videomach64
- xorg.xf86videomga
- xorg.xf86videoneomagic
- xorg.xf86videonouveau
- xorg.xf86videonv
- xorg.xf86videoomap
- xorg.xf86videoqxl
- xorg.xf86videor128
- xorg.xf86videorendition
- xorg.xf86videosiliconmotion
- xorg.xf86videosis
- xorg.xf86videosisusb
- xorg.xf86videosuncg6
- xorg.xf86videosunffb
- xorg.xf86videosunleo
- xorg.xf86videotdfx
- xorg.xf86videotrident
- xorg.xf86videovboxvideo
- xorg.xf86videovesa
- xorg.xf86videovmware
- xorg.xf86videoxgi
- xorg.xinit
- xorg.xkbcomp
- xorg.xorgserver
- xrdp
- xvfb_run
- xwayland
- ytfzf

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

akira-unstable:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/graphics/akira/default.nix:70:5:
```
   |
70 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

apostrophe:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/apostrophe/default.nix:52:5:
```
   |
52 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: meson-cmake
Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/editors/apostrophe/default.nix:26:3:
```
   |
26 |   nativeBuildInputs = [ meson ninja cmake pkg-config desktop-file-utils
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md

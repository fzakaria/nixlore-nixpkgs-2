From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.1.3 -> 21.1.4
Date: Thu, 01 Jul 2021 20:25:10 +0000
Message-ID: <128873.c872527960@nixpkgs.nixlore.dev>
In-Reply-To: <128873@nixpkgs.nixlore.dev>
References: <128873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128873#issuecomment-872527960
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128873` at e23145b6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- asymptote
- electron_3
- electron_4
- electron_5
- exodus
- forge
- gtkd
- plover.stable
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- rocm-opencl-icd
- rocm-opencl-runtime
- spotifywm
- tilix

  705 packages skipped due to time constraints:

- adapta-gtk-theme
- akira-unstable
- almanah
- alpine-make-vm-image
- alttab
- anbox
- anki
- ankisyncd
- apostrophe
- aqemu
- ...

  89 packages built successfully:

- amtk
- appgate-sdp
- avocode
- bamf
- blur-effect
- cage
- cardboard
- clutter (gnome.clutter)
- clutter-gst (gnome.clutter-gst)
- clutter-gtk (gnome.clutter-gtk)
- cogl (gnome.cogl)
- dwl
- egl-wayland
- electron (electron_13)
- electron_10
- electron_11
- electron_12
- electron_6
- electron_7
- electron_8
- electron_9
- fbida
- fgallery
- gjs (gnome.gjs)
- gnome.gdm
- gnome.gnome-clocks
- gtksourceview (gnome.gtksourceview ,gtksourceview3 ,xfce.gtksourceview)
- gtksourceview4 (gnome.gtksourceview4)
- libdazzle (gnome.libdazzle)
- i3
- libhandy
- libretro.freeintv
- libretro.o2em
- libretro.prosystem
- libretro.sameboy
- libretro.vecx
- mesa
- nix-tour
- pantheon.elementary-dock
- pantheon.switchboard
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-datetime
- pantheon.switchboard-plug-display
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-notifications
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-printers
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-plug-sharing
- pantheon.switchboard-plug-sound
- python38Packages.ewmh
- python38Packages.i3ipc
- python38Packages.skytemple-ssb-debugger
- python38Packages.xlib
- python38Packages.xvfbwrapper
- python39Packages.i3ipc
- python39Packages.pyside
- python39Packages.pysideTools
- python39Packages.xlib
- python39Packages.xvfbwrapper
- retroarch
- retroarchBare
- selinux-sandbox
- stretchly
- sysprof
- teleprompter
- tinywl
- uivonim
- vieb
- virglrenderer
- vscode
- vscode-with-extensions
- waybox
- wbg
- wio
- wlroots
- xf86_input_wacom
- xorg.xf86inputevdev
- xorg.xf86inputlibinput
- xorg.xf86inputsynaptics
- xorg.xf86videodummy
- xorg.xinit
- xorg.xorgserver
- xvfb-run
- xwayland

--------

Result of `nixpkgs-review pr 128873` at e23145b6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- electron_3
- electron_4
- electron_5
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- obinskit
- plover.stable
- vdrPlugins.vaapidevice

  1 package failed to build:

- termius <https://gist.github.com/e1bc1bcfed5a4a88fc808e6482f78f9f>

  944 packages skipped due to time constraints:

- Sylk
- adapta-gtk-theme
- akira-unstable
- almanah
- alpine-make-vm-image
- altair
- alttab
- anbox
- anki
- anki-bin
- ...

  83 packages built successfully:

- _1password-gui
- amtk
- authy
- azuredatastudio
- bamf
- blockbench-electron
- cage
- cardboard
- clutter (gnome.clutter)
- clutter-gtk (gnome.clutter-gtk)
- cogl (gnome.cogl)
- driversi686Linux.mesa
- dwl
- egl-wayland
- electron (electron_13)
- electron_10
- electron_11
- electron_12
- electron_6
- electron_7
- electron_8
- electron_9
- enpass
- exodus
- freetube
- gitkraken
- gjs (gnome.gjs)
- gnome.gnome-clocks
- gtksourceview (gnome.gtksourceview ,gtksourceview3 ,xfce.gtksourceview)
- gtksourceview4 (gnome.gtksourceview4)
- i3
- jitsi-meet-electron
- libhandy
- logseq
- marp
- mesa
- nix-tour
- obsidian
- pantheon.switchboard
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-datetime
- pantheon.switchboard-plug-display
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-printers
- pantheon.switchboard-plug-sharing
- pantheon.switchboard-plug-sound
- postman
- primusLib
- python38Packages.ewmh
- python38Packages.i3ipc
- python38Packages.skytemple-ssb-debugger
- python38Packages.xlib
- python38Packages.xvfbwrapper
- python39Packages.i3ipc
- python39Packages.pyside
- python39Packages.pysideTools
- python39Packages.xlib
- python39Packages.xvfbwrapper
- skypeforlinux
- steam-run-native
- super-productivity
- teams
- teleprompter
- tinywl
- typora
- uivonim
- virglrenderer
- vivaldi
- vscode
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- wlroots
- xf86_input_wacom
- xorg.xf86inputevdev
- xorg.xf86inputlibinput
- xorg.xf86videodummy
- xorg.xinit
- xorg.xorgserver
- xvfb-run
- xwayland

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

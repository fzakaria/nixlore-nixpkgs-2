From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: 1.20.12 -> 1.20.13
Date: Tue, 03 Aug 2021 05:30:34 +0000
Message-ID: <132485.c891541442@nixpkgs.nixlore.dev>
In-Reply-To: <132485@nixpkgs.nixlore.dev>
References: <132485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132485#issuecomment-891541442
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132485` at 0687032f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- plover.stable
- vdrPlugins.vaapidevice

  11 packages failed to build:

- gtksourceview4 <https://gist.github.com/3cd0324fce95dd771330c22c95624d30> (gnome.gtksourceview4)
- vimiv <https://gist.github.com/558bf03a8c0393ab325a4217a09de511>
- xorg.xf86videoark <https://gist.github.com/933e183d4fb9d435dc48aef5998c373d>
- xorg.xf86videogeode <https://gist.github.com/07b1003a75ddb3f7232f5f4691ffee45>
- xorg.xf86videoglide <https://gist.github.com/c72a6e8413b80e1ccd49c4073158fb63>
- xorg.xf86videonewport <https://gist.github.com/487823c7235e275691bcd2c64c91fe46>
- xorg.xf86videos3virge <https://gist.github.com/50eeb13b20860029c0aae7a134655cb5>
- xorg.xf86videosavage <https://gist.github.com/dcd3c9246ae1564a80d867fae0493600>
- xorg.xf86videotga <https://gist.github.com/0113e9881ba9047f589578b99b707481>
- xorg.xf86videovoodoo <https://gist.github.com/63a107d057ccfcfde0de1a4c1b649ac6>
- xorg.xf86videowsfb <https://gist.github.com/1d9a01c2dc1b7285267574549cc54622>

  306 packages skipped due to time constraints:

- adapta-gtk-theme
- akira-unstable
- almanah
- apostrophe
- authenticator
- balsa
- banking
- baobab (gnome.baobab)
- bottles
- caerbannog
- ...

  131 packages built successfully:

- alttab
- amtk
- autokey
- autotiling
- bamf
- bumblebee
- dockbarx
- flashfocus
- flatpak
- flent
- frame
- gajim
- geis
- girara
- gjs (gnome.gjs)
- gnome.devhelp
- gnome.gdm
- gnome.gnome-clocks
- gnome.gnome-user-share
- gtksourceview (gnome.gtksourceview ,gtksourceview3 ,xfce.gtksourceview)
- libdazzle (gnome.libdazzle)
- gnome.mutter334 (pantheon.mutter)
- gnome.nautilus
- grail
- i3
- i3-balance-workspace
- i3-layout-manager
- i3-resurrect
- i3-wk-switch
- i3altlayout
- joystickwake
- kazam
- libadwaita
- libhandy
- lutris-free
- lutris-unwrapped
- nwg-wrapper
- ostree
- pa_applet
- pantheon.elementary-dock
- pantheon.elementary-feedback
- pantheon.gala
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-pantheon-shell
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
- paperwork
- perl532Packages.Gtk3ImageView
- perl534Packages.Gtk3ImageView
- powerline (python39Packages.powerline)
- python38Packages.dogtail
- python38Packages.ewmh
- python38Packages.i3ipc
- python38Packages.liblarch
- python38Packages.powerline
- python38Packages.py3status
- python38Packages.pynput
- python38Packages.pystray
- python38Packages.ueberzug
- python38Packages.xlib
- python38Packages.xvfbwrapper
- python39Packages.dogtail
- python39Packages.ewmh
- python39Packages.i3ipc
- python39Packages.liblarch
- python39Packages.py3status
- python39Packages.pynput
- python39Packages.pystray
- ueberzug (python39Packages.ueberzug)
- python39Packages.xlib
- python39Packages.xvfbwrapper
- raiseorlaunch
- safeeyes
- selinux-sandbox
- solaar
- sublime-music
- sway-contrib.inactive-windows-transparency
- sysprof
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
- xorg.xf86videoapm
- xorg.xf86videoast
- xorg.xf86videochips
- xorg.xf86videocirrus
- xorg.xf86videodummy
- xorg.xf86videofbdev
- xorg.xf86videoi128
- xorg.xf86videoi740
- xorg.xf86videoneomagic
- xorg.xf86videoomap
- xorg.xf86videoopenchrome
- xorg.xf86videor128
- xorg.xf86videorendition
- xorg.xf86videosiliconmotion
- xorg.xf86videosisusb
- xorg.xf86videosuncg6
- xorg.xf86videosunffb
- xorg.xf86videosunleo
- xorg.xf86videotdfx
- xorg.xf86videov4l
- xorg.xf86videovboxvideo
- xorg.xf86videovesa
- xorg.xf86videovmware
- xorg.xinit
- xorg.xorgserver
- xvfb-run

  52 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2424:5:
```
     |
2424 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2079:5:
```
     |
2079 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2604:5:
```
     |
2604 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2604:5:
```
     |
2604 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2514:5:
```
     |
2514 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2319:5:
```
     |
2319 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2559:5:
```
     |
2559 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2289:5:
```
     |
2289 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2319:5:
```
     |
2319 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2079:5:
```
     |
2079 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2529:5:
```
     |
2529 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2544:5:
```
     |
2544 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2544:5:
```
     |
2544 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2364:5:
```
     |
2364 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2304:5:
```
     |
2304 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2424:5:
```
     |
2424 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2439:5:
```
     |
2439 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2499:5:
```
     |
2499 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1974:5:
```
     |
1974 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2154:5:
```
     |
2154 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2289:5:
```
     |
2289 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2559:5:
```
     |
2559 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2574:5:
```
     |
2574 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2229:5:
```
     |
2229 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2439:5:
```
     |
2439 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2364:5:
```
     |
2364 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2634:5:
```
     |
2634 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2184:5:
```
     |
2184 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2649:5:
```
     |
2649 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2499:5:
```
     |
2499 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2109:5:
```
     |
2109 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2304:5:
```
     |
2304 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2229:5:
```
     |
2229 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2184:5:
```
     |
2184 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2259:5:
```
     |
2259 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2514:5:
```
     |
2514 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2349:5:
```
     |
2349 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2049:5:
```
     |
2049 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2259:5:
```
     |
2259 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2349:5:
```
     |
2349 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2529:5:
```
     |
2529 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2049:5:
```
     |
2049 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2574:5:
```
     |
2574 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2109:5:
```
     |
2109 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2634:5:
```
     |
2634 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2649:5:
```
     |
2649 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2169:5:
```
     |
2169 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1974:5:
```
     |
1974 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2154:5:
```
     |
2154 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2139:5:
```
     |
2139 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2169:5:
```
     |
2169 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2139:5:
```
     |
2139 |     meta.platforms = lib.platforms.unix;
     |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132485` at 0687032f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- easyeffects
- gtkd
- plover.stable
- tilix

  9 packages failed to build:

- vimiv <https://gist.github.com/c1ccdea8cbb7830dbbc05f074cbcf1dc>
- xorg.xf86videoark <https://gist.github.com/46a22fca65ccb9bbbafca91f10050568>
- xorg.xf86videoglide <https://gist.github.com/adb41b79e00681fc9f55838acb1b1354>
- xorg.xf86videonewport <https://gist.github.com/c6be8565cc955dd72f7fbcb870591400>
- xorg.xf86videos3virge <https://gist.github.com/c79cad5d162fb81b396ce129d8a26967>
- xorg.xf86videosavage <https://gist.github.com/7dd3015288e1414766098a267e3f1dd1>
- xorg.xf86videotga <https://gist.github.com/a41a79f9ee34a704537a4df8ed07a66f>
- xorg.xf86videovoodoo <https://gist.github.com/f68c76a67d201c1922091378a8107cbc>
- xorg.xf86videowsfb <https://gist.github.com/9a066d5a293289e6755290b7807c0742>

  280 packages skipped due to time constraints:

- adapta-gtk-theme
- akira-unstable
- almanah
- apostrophe
- balsa
- banking
- baobab (gnome.baobab)
- caerbannog
- caffeine-ng
- calls
- ...

  128 packages built successfully:

- alttab
- amtk
- autokey
- autotiling
- bamf
- dockbarx
- flashfocus
- flatpak
- flent
- frame
- gajim
- geis
- girara
- gjs (gnome.gjs)
- gnome.accerciser
- gnome.devhelp
- gnome.gdm
- gnome.gnome-clocks
- gnome.gnome-user-share
- gtksourceview (gnome.gtksourceview ,gtksourceview3 ,xfce.gtksourceview)
- gtksourceview4 (gnome.gtksourceview4)
- libdazzle (gnome.libdazzle)
- gnome.mutter334 (pantheon.mutter)
- gnome.nautilus
- grail
- i3
- i3-balance-workspace
- i3-layout-manager
- i3-resurrect
- i3-wk-switch
- i3altlayout
- joystickwake
- kazam
- libadwaita
- libhandy
- nwg-wrapper
- ostree
- pa_applet
- pantheon.elementary-dock
- pantheon.elementary-feedback
- pantheon.gala
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-pantheon-shell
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
- paperwork
- perl532Packages.Gtk3ImageView
- perl534Packages.Gtk3ImageView
- powerline (python39Packages.powerline)
- python38Packages.dogtail
- python38Packages.ewmh
- python38Packages.i3ipc
- python38Packages.liblarch
- python38Packages.powerline
- python38Packages.py3status
- python38Packages.pynput
- python38Packages.pystray
- python38Packages.ueberzug
- python38Packages.xlib
- python38Packages.xvfbwrapper
- python39Packages.dogtail
- python39Packages.ewmh
- python39Packages.i3ipc
- python39Packages.liblarch
- python39Packages.py3status
- python39Packages.pynput
- python39Packages.pystray
- ueberzug (python39Packages.ueberzug)
- python39Packages.xlib
- python39Packages.xvfbwrapper
- raiseorlaunch
- safeeyes
- selinux-sandbox
- solaar
- sublime-music
- sway-contrib.inactive-windows-transparency
- sysprof
- x11docker
- x2goserver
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
- xorg.xf86inputvoid
- xorg.xf86videoapm
- xorg.xf86videoast
- xorg.xf86videochips
- xorg.xf86videocirrus
- xorg.xf86videodummy
- xorg.xf86videofbdev
- xorg.xf86videoi740
- xorg.xf86videomach64
- xorg.xf86videomga
- xorg.xf86videoneomagic
- xorg.xf86videoomap
- xorg.xf86videoopenchrome
- xorg.xf86videor128
- xorg.xf86videorendition
- xorg.xf86videosisusb
- xorg.xf86videosuncg6
- xorg.xf86videosunffb
- xorg.xf86videosunleo
- xorg.xf86videotdfx
- xorg.xf86videotrident
- xorg.xf86videovboxvideo
- xorg.xf86videovesa
- xorg.xf86videoxgi
- xorg.xinit
- xorg.xorgserver
- xvfb-run

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

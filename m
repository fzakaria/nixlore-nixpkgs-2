From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Thu, 18 Mar 2021 20:33:37 +0000
Message-ID: <116724.c802274934@nixpkgs.nixlore.dev>
In-Reply-To: <116724@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#issuecomment-802274934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116724` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

94 packages marked as broken and skipped:

- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-contacts
- libsForQt512.akonadi-import-wizard
- libsForQt512.akonadiconsole
- libsForQt512.akregator
- libsForQt512.calendarsupport
- libsForQt512.eventviews
- libsForQt512.incidenceeditor
- libsForQt512.kaddressbook
- libsForQt512.kalarm
- libsForQt512.kde-cli-tools
- libsForQt512.kdepim-addons
- libsForQt512.kdepim-runtime
- libsForQt512.kdeplasma-addons
- libsForQt512.kgpg
- libsForQt512.khotkeys
- libsForQt512.kinfocenter
- libsForQt512.kmail
- libsForQt512.kmail-account-wizard
- libsForQt512.kmailtransport
- libsForQt512.kmenuedit
- libsForQt512.knotes
- libsForQt512.konqueror
- libsForQt512.kontact
- libsForQt512.korganizer
- libsForQt512.kreport
- libsForQt512.krohnkite
- libsForQt512.ksysguard
- libsForQt512.kwin-dynamic-workspaces
- libsForQt512.kwin-tiling
- libsForQt512.libgravatar
- libsForQt512.libkdepim
- libsForQt512.libkgapi
- libsForQt512.libksieve
- libsForQt512.libksysguard
- libsForQt512.mailcommon
- libsForQt512.mailimporter
- libsForQt512.marble
- libsForQt512.mbox-importer
- libsForQt512.parachute
- libsForQt512.pim-data-exporter
- libsForQt512.pim-sieve-editor
- libsForQt512.pimcommon
- libsForQt512.plasma-desktop
- libsForQt512.plasma-disks
- libsForQt512.plasma-vault
- libsForQt512.plasma-workspace
- libsForQt512.powerdevil
- libsForQt512.systemsettings
- libsForQt514.akonadi-calendar
- libsForQt514.akonadi-contacts
- libsForQt514.akonadi-import-wizard
- libsForQt514.akonadiconsole
- libsForQt514.akregator
- libsForQt514.calendarsupport
- libsForQt514.eventviews
- libsForQt514.incidenceeditor
- libsForQt514.kaddressbook
- libsForQt514.kalarm
- libsForQt514.kde-cli-tools
- libsForQt514.kdepim-addons
- libsForQt514.kdepim-runtime
- libsForQt514.kdeplasma-addons
- libsForQt514.kgpg
- libsForQt514.khotkeys
- libsForQt514.kinfocenter
- libsForQt514.kmail
- libsForQt514.kmail-account-wizard
- libsForQt514.kmailtransport
- libsForQt514.kmenuedit
- libsForQt514.knotes
- libsForQt514.kontact
- libsForQt514.korganizer
- libsForQt514.krohnkite
- libsForQt514.ksysguard
- libsForQt514.kwin-dynamic-workspaces
- libsForQt514.kwin-tiling
- libsForQt514.libgravatar
- libsForQt514.libkdepim
- libsForQt514.libksieve
- libsForQt514.mailcommon
- libsForQt514.mailimporter
- libsForQt514.mbox-importer
- libsForQt514.parachute
- libsForQt514.pim-data-exporter
- libsForQt514.pim-sieve-editor
- libsForQt514.pimcommon
- libsForQt514.plasma-desktop
- libsForQt514.plasma-disks
- libsForQt514.plasma-workspace
- libsForQt514.powerdevil
- libsForQt514.systemsettings
- multibootusb
- toggldesktop

  4 packages failed to build and already failed to build on hydra master:

- anki: log was empty
- ankisyncd: log was empty
- calamares: log was empty
- spyder: log was empty

  243 packages failed to build and are new build failures:

- amarok: log was empty
- (amarok-kf5): log was empty
- calibre: log was empty
- calligra: log was empty
- clipgrab: log was empty
- cq-editor: log was empty
- csound-qt: log was empty
- eagle: log was empty
- falkon: log was empty
- fcitx-engines.libpinyin: log was empty
- fcitx5-chinese-addons: log was empty
- frescobaldi: log was empty
- ghostwriter: log was empty
- golden-cheetah: log was empty
- hydrus: log was empty
- insync-v3: log was empty
- kbibtex: log was empty
- kdev-php: log was empty
- kdev-python: log was empty
- kdevelop: log was empty
- kdevelop-unwrapped: log was empty
- kexi: log was empty
- libsForQt5.akonadi-calendar: log was empty
- (libsForQt515.akonadi-calendar: log was empty
- ,plasma5Packages.akonadi-calendar): log was empty
- libsForQt5.akonadi-contacts: log was empty
- (libsForQt515.akonadi-contacts: log was empty
- ,plasma5Packages.akonadi-contacts): log was empty
- libsForQt5.akonadi-import-wizard: log was empty
- (libsForQt515.akonadi-import-wizard: log was empty
- ,plasma5Packages.akonadi-import-wizard): log was empty
- libsForQt5.akonadiconsole: log was empty
- (libsForQt515.akonadiconsole: log was empty
- ,plasma5Packages.akonadiconsole): log was empty
- libsForQt5.akregator: log was empty
- (libsForQt515.akregator: log was empty
- ,plasma5Packages.akregator): log was empty
- libsForQt5.calendarsupport: log was empty
- (libsForQt515.calendarsupport: log was empty
- ,plasma5Packages.calendarsupport): log was empty
- libsForQt5.eventviews: log was empty
- (libsForQt515.eventviews: log was empty
- ,plasma5Packages.eventviews): log was empty
- qt5Full: log was empty
- (qt5.full): log was empty
- libsForQt5.incidenceeditor: log was empty
- (libsForQt515.incidenceeditor: log was empty
- ,plasma5Packages.incidenceeditor): log was empty
- libsForQt5.kaddressbook: log was empty
- (libsForQt515.kaddressbook: log was empty
- ,plasma5Packages.kaddressbook): log was empty
- libsForQt5.kalarm: log was empty
- (libsForQt515.kalarm: log was empty
- ,plasma5Packages.kalarm): log was empty
- libsForQt5.kde-cli-tools: log was empty
- (libsForQt515.kde-cli-tools: log was empty
- ,plasma5Packages.kde-cli-tools): log was empty
- libsForQt5.kdepim-addons: log was empty
- (libsForQt515.kdepim-addons: log was empty
- ,plasma5Packages.kdepim-addons): log was empty
- libsForQt5.kdepim-runtime: log was empty
- (libsForQt515.kdepim-runtime: log was empty
- ,plasma5Packages.kdepim-runtime): log was empty
- libsForQt5.kdeplasma-addons: log was empty
- (libsForQt515.kdeplasma-addons: log was empty
- ,plasma5Packages.kdeplasma-addons): log was empty
- libsForQt5.kgpg: log was empty
- (libsForQt515.kgpg: log was empty
- ,plasma5Packages.kgpg): log was empty
- libsForQt5.khotkeys: log was empty
- (libsForQt515.khotkeys: log was empty
- ,plasma5Packages.khotkeys): log was empty
- libsForQt5.kinfocenter: log was empty
- (libsForQt515.kinfocenter: log was empty
- ,plasma5Packages.kinfocenter): log was empty
- libsForQt5.kmail: log was empty
- (libsForQt515.kmail: log was empty
- ,plasma5Packages.kmail): log was empty
- libsForQt5.kmail-account-wizard: log was empty
- (libsForQt515.kmail-account-wizard: log was empty
- ,plasma5Packages.kmail-account-wizard): log was empty
- libsForQt5.kmailtransport: log was empty
- (libsForQt515.kmailtransport: log was empty
- ,plasma5Packages.kmailtransport): log was empty
- libsForQt5.kmenuedit: log was empty
- (libsForQt515.kmenuedit: log was empty
- ,plasma5Packages.kmenuedit): log was empty
- libsForQt5.knotes: log was empty
- (libsForQt515.knotes: log was empty
- ,plasma5Packages.knotes): log was empty
- libsForQt5.konqueror: log was empty
- (libsForQt515.konqueror: log was empty
- ,plasma5Packages.konqueror): log was empty
- libsForQt5.kontact: log was empty
- (libsForQt515.kontact: log was empty
- ,plasma5Packages.kontact): log was empty
- libsForQt5.korganizer: log was empty
- (libsForQt515.korganizer: log was empty
- ,plasma5Packages.korganizer): log was empty
- libsForQt5.kreport: log was empty
- (libsForQt515.kreport: log was empty
- ,plasma5Packages.kreport): log was empty
- libsForQt5.krohnkite: log was empty
- (libsForQt515.krohnkite: log was empty
- ,plasma5Packages.krohnkite): log was empty
- libsForQt5.ksysguard: log was empty
- (libsForQt515.ksysguard: log was empty
- ,plasma5Packages.ksysguard): log was empty
- libsForQt5.kwin-dynamic-workspaces: log was empty
- (libsForQt515.kwin-dynamic-workspaces: log was empty
- ,plasma5Packages.kwin-dynamic-workspaces): log was empty
- libsForQt5.kwin-tiling: log was empty
- (libsForQt515.kwin-tiling: log was empty
- ,plasma5Packages.kwin-tiling): log was empty
- libsForQt5.libgravatar: log was empty
- (libsForQt515.libgravatar: log was empty
- ,plasma5Packages.libgravatar): log was empty
- libsForQt5.libkdepim: log was empty
- (libsForQt515.libkdepim: log was empty
- ,plasma5Packages.libkdepim): log was empty
- libsForQt5.libkgapi: log was empty
- (libsForQt515.libkgapi: log was empty
- ,plasma5Packages.libkgapi): log was empty
- libsForQt5.libksieve: log was empty
- (libsForQt515.libksieve: log was empty
- ,plasma5Packages.libksieve): log was empty
- libsForQt5.libksysguard: log was empty
- (libsForQt515.libksysguard: log was empty
- ,plasma5Packages.libksysguard): log was empty
- libsForQt5.mailcommon: log was empty
- (libsForQt515.mailcommon: log was empty
- ,plasma5Packages.mailcommon): log was empty
- libsForQt5.mailimporter: log was empty
- (libsForQt515.mailimporter: log was empty
- ,plasma5Packages.mailimporter): log was empty
- libsForQt5.marble: log was empty
- (libsForQt515.marble: log was empty
- ,plasma5Packages.marble): log was empty
- libsForQt5.mbox-importer: log was empty
- (libsForQt515.mbox-importer: log was empty
- ,plasma5Packages.mbox-importer): log was empty
- libsForQt5.parachute: log was empty
- (libsForQt515.parachute: log was empty
- ,plasma5Packages.parachute): log was empty
- libsForQt5.pim-data-exporter: log was empty
- (libsForQt515.pim-data-exporter: log was empty
- ,plasma5Packages.pim-data-exporter): log was empty
- libsForQt5.pim-sieve-editor: log was empty
- (libsForQt515.pim-sieve-editor: log was empty
- ,plasma5Packages.pim-sieve-editor): log was empty
- libsForQt5.pimcommon: log was empty
- (libsForQt515.pimcommon: log was empty
- ,plasma5Packages.pimcommon): log was empty
- libsForQt5.plasma-desktop: log was empty
- (libsForQt515.plasma-desktop: log was empty
- ,plasma5Packages.plasma-desktop): log was empty
- libsForQt5.plasma-disks: log was empty
- (libsForQt515.plasma-disks: log was empty
- ,plasma5Packages.plasma-disks): log was empty
- libsForQt5.plasma-vault: log was empty
- (libsForQt515.plasma-vault: log was empty
- ,plasma5Packages.plasma-vault): log was empty
- libsForQt5.plasma-workspace: log was empty
- (libsForQt515.plasma-workspace: log was empty
- ,plasma5Packages.plasma-workspace): log was empty
- libsForQt5.powerdevil: log was empty
- (libsForQt515.powerdevil: log was empty
- ,plasma5Packages.powerdevil): log was empty
- qt5.qtwebengine: plain log <https://termbin.com/jwtx>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/28b896f3fad1cadbeb8eddf205524012/raw/index.html>
- (libsForQt5.qtwebengine: log was empty
- ,qt515.qtwebengine): log was empty
- qt5.qtwebview: log was empty
- (libsForQt5.qtwebview: log was empty
- ,qt515.qtwebview): log was empty
- libsForQt5.systemsettings: log was empty
- (libsForQt515.systemsettings: log was empty
- ,plasma5Packages.systemsettings): log was empty
- qt514.full: log was empty
- (libsForQt514.full): log was empty
- libsForQt514.konqueror: log was empty
- libsForQt514.kreport: log was empty
- libsForQt514.libkgapi: log was empty
- libsForQt514.libksysguard: log was empty
- libsForQt514.marble: log was empty
- libsForQt514.plasma-vault: log was empty
- qt514.qtwebengine: log was empty
- (libsForQt514.qtwebengine): log was empty
- qt514.qtwebview: log was empty
- (libsForQt514.qtwebview): log was empty
- luminanceHDR: log was empty
- mellowplayer: log was empty
- mendeley: log was empty
- minizincide: log was empty
- mnemosyne: log was empty
- musescore: log was empty
- nextcloud-client: log was empty
- nmapsi4: log was empty
- onionshare-gui: log was empty
- p4v: log was empty
- pentobi: log was empty
- psi: log was empty
- psi-plus: log was empty
- python-qt: log was empty
- python38Packages.foxdot: log was empty
- python38Packages.pyqtwebengine: log was empty
- python38Packages.pyside2: log was empty
- python38Packages.pyside2-tools: log was empty
- (python38Packages.spyder): log was empty
- python38Packages.spyder_3: log was empty
- python38Packages.tumpa: log was empty
- python39Packages.foxdot: log was empty
- python39Packages.pyqtwebengine: log was empty
- python39Packages.pyside2: log was empty
- python39Packages.pyside2-tools: log was empty
- python39Packages.tumpa: log was empty
- qmapshack: log was empty
- qolibri: log was empty
- qsyncthingtray: log was empty
- qutebrowser: log was empty
- radare2-cutter: log was empty
- rssguard: log was empty
- rstudio: log was empty
- rstudioWrapper: log was empty
- seafile-client: log was empty
- sigil: log was empty
- skrooge: log was empty
- sl1-to-photon: log was empty
- sonic-pi: log was empty
- supercollider: log was empty
- supercollider_scel: log was empty
- syncplay: log was empty
- syncthingtray: log was empty
- tageditor: log was empty
- teamspeak_client: log was empty
- trojita: log was empty
- vnote: log was empty
- wacomtablet: log was empty
- webmacs: log was empty
- yuzu-ea: log was empty
- yuzu-mainline: log was empty
- zanshin: log was empty
- zeal: log was empty
- zombietrackergps: log was empty

4 packages built:

- qt512.full (libsForQt512.full)
- qt512.qtwebengine (libsForQt512.qtwebengine)
- qt512.qtwebview (libsForQt512.qtwebview)
- plex-media-player

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

calamares:

warning: build-tools-in-build-inputs
util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/calamares/default.nix:18:3:
```
   |
18 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

calibre:

warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/misc/calibre/default.nix:65:3:
```
   |
65 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

calligra:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/office/calligra/default.nix:58:5:
```
   |
58 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/office/calligra/default.nix:58:5:
```
   |
58 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
git is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/office/calligra/default.nix:26:3:
```
   |
26 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

clipgrab:

warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/video/clipgrab/default.nix:27:3:
```
   |
27 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/video/clipgrab/default.nix:45:3:
```
   |
45 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

csound-qt:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/csound/csound-qt/default.nix:48:5:
```
   |
48 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
desktop-file-utils is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/csound/csound-qt/default.nix:27:3:
```
   |
27 |   buildInputs = [ csound desktop-file-utils rtmidi ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

falkon:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/browsers/falkon/default.nix:53:5:
```
   |
53 |     license     = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

golden-cheetah:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/golden-cheetah/default.nix:76:5:
```
   |
76 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/golden-cheetah/default.nix:75:5:
```
   |
75 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

hydrus:

warning: unused-argument
Unused argument: `qt5`.
Near pkgs/applications/graphics/hydrus/default.nix:4:3:
```
  |
4 | , qt5
  |   ^
```
insync-v3:

warning: unused-argument
Unused argument: `glibc`.
Near pkgs/applications/networking/insync/v3.nix:6:3:
```
  |
6 | , glibc
  |   ^
```
warning: unused-argument
Unused argument: `glib`.
Near pkgs/applications/networking/insync/v3.nix:7:3:
```
  |
7 | , glib
  |   ^
```
kdevelop:

warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
kdevelop-unwrapped:

warning: unused-argument
Unused argument: `qtbase`.
Near pkgs/applications/editors/kdevelop5/kdevelop.nix:3:54:
```
  |
3 | , qtquickcontrols, qtwebkit, qttools, kde-cli-tools, qtbase
  |                                                      ^
```
kdev-php:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/kdevelop5/kdev-php.nix:22:5:
```
   |
22 |     license = [ licenses.gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

kdev-python:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/kdevelop5/kdev-python.nix:26:5:
```
   |
26 |     license = [ licenses.gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

kexi:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/office/kexi/default.nix:55:5:
```
   |
55 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/office/kexi/default.nix:55:5:
```
   |
55 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.akonadi-calendar:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-calendar.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-calendar.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.akonadiconsole:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadiconsole.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadiconsole.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadiconsole.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.akonadi-contacts:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-contacts.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-contacts.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.akonadi-import-wizard:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-import-wizard.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2Plus lgpl21Plus fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.akregator:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akregator.nix:15:5:
```
   |
15 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akregator.nix:15:5:
```
   |
15 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akregator.nix:15:5:
```
   |
15 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.calendarsupport:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/calendarsupport.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/calendarsupport.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/calendarsupport.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.eventviews:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/eventviews.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/eventviews.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/eventviews.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.incidenceeditor:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/incidenceeditor.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/incidenceeditor.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/incidenceeditor.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kaddressbook:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kaddressbook.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kaddressbook.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kaddressbook.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kalarm:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kalarm.nix:22:5:
```
   |
22 |     license = with lib.licenses; [ gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kde-cli-tools:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kdepim-runtime:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdepim-runtime/default.nix:14:5:
```
   |
14 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdepim-runtime/default.nix:14:5:
```
   |
14 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdepim-runtime/default.nix:14:5:
```
   |
14 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kdeplasma-addons:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kgpg:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kgpg.nix:21:5:
```
   |
21 |     license = [ lib.licenses.gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.khotkeys:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kinfocenter:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kmail-account-wizard:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmail-account-wizard.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmail-account-wizard.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmail-account-wizard.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kmail:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmail.nix:16:5:
```
   |
16 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmail.nix:16:5:
```
   |
16 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmail.nix:16:5:
```
   |
16 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kmailtransport:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmailtransport.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmailtransport.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmailtransport.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kmenuedit:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.knotes:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/kde/default.nix:48:9:
```
   |
48 |         meta = {
   |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: license-missing
Package is missing a license

Near pkgs/applications/kde/default.nix:48:9:
```
   |
48 |         meta = {
   |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

libsForQt5.konqueror:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/konqueror.nix:25:5:
```
   |
25 |     license = with lib.licenses; [ gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/kde/konqueror.nix:26:5:
```
   |
26 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

libsForQt5.kontact:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kontact.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kontact.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kontact.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.korganizer:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/korganizer.nix:16:5:
```
   |
16 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/korganizer.nix:16:5:
```
   |
16 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/korganizer.nix:16:5:
```
   |
16 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kreport:

warning: unclear-gpl
`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/kreport/default.nix:22:5:
```
   |
22 |     license = licenses.lgpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.ksysguard:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kwin-tiling:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/3rdparty/kwin/scripts/tiling.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.libgravatar:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libgravatar.nix:10:5:
```
   |
10 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libgravatar.nix:10:5:
```
   |
10 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libgravatar.nix:10:5:
```
   |
10 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.libkdepim:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libkdepim.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libkdepim.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libkdepim.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.libkgapi:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libkgapi.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libkgapi.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libkgapi.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.libksieve:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libksieve.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libksieve.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libksieve.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.libksysguard:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.mailcommon:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mailcommon.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mailcommon.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mailcommon.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.mailimporter:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mailimporter.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mailimporter.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mailimporter.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.marble:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/marble.nix:10:3:
```
   |
10 |   meta.license = with lib.licenses; [ lgpl21 gpl3 ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/marble.nix:10:3:
```
   |
10 |   meta.license = with lib.licenses; [ lgpl21 gpl3 ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/kde/default.nix:48:9:
```
   |
48 |         meta = {
   |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

libsForQt5.mbox-importer:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mbox-importer.nix:10:5:
```
   |
10 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mbox-importer.nix:10:5:
```
   |
10 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mbox-importer.nix:10:5:
```
   |
10 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.pimcommon:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pimcommon.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pimcommon.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pimcommon.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.pim-data-exporter:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pim-data-exporter.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pim-data-exporter.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pim-data-exporter.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.pim-sieve-editor:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pim-sieve-editor.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pim-sieve-editor.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pim-sieve-editor.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.plasma-desktop:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.plasma-disks:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.plasma-vault:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.plasma-workspace:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.powerdevil:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

qt5Full:

warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
qt5.qtwebengine:

warning: unclear-gpl
`fdl13` is a deprecated license, check if project uses `fdl13Plus` or `fdl13Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:57:5:
```
   |
57 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:57:5:
```
   |
57 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:57:5:
```
   |
57 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:57:5:
```
   |
57 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/modules/qtwebengine.nix:42:3:
```
   |
42 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
error: no-flags-spaces
`qmakeFlags` cannot contain spaces, please use `qmakeFlagsArray` in Bash.

Near pkgs/development/libraries/qt-5/modules/qtwebengine.nix:153:3:
```
    |
153 |   qmakeFlags = if stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md

calamares:

warning: build-tools-in-build-inputs
util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/calamares/default.nix:18:3:
```
   |
18 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

calibre:

warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/misc/calibre/default.nix:65:3:
```
   |
65 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

calligra:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/office/calligra/default.nix:58:5:
```
   |
58 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/office/calligra/default.nix:58:5:
```
   |
58 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
git is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/office/calligra/default.nix:26:3:
```
   |
26 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

clipgrab:

warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/video/clipgrab/default.nix:27:3:
```
   |
27 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/video/clipgrab/default.nix:45:3:
```
   |
45 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

csound-qt:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/csound/csound-qt/default.nix:48:5:
```
   |
48 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
desktop-file-utils is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/csound/csound-qt/default.nix:27:3:
```
   |
27 |   buildInputs = [ csound desktop-file-utils rtmidi ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

falkon:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/browsers/falkon/default.nix:53:5:
```
   |
53 |     license     = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

golden-cheetah:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/golden-cheetah/default.nix:76:5:
```
   |
76 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/golden-cheetah/default.nix:75:5:
```
   |
75 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

hydrus:

warning: unused-argument
Unused argument: `qt5`.
Near pkgs/applications/graphics/hydrus/default.nix:4:3:
```
  |
4 | , qt5
  |   ^
```
insync-v3:

warning: unused-argument
Unused argument: `glibc`.
Near pkgs/applications/networking/insync/v3.nix:6:3:
```
  |
6 | , glibc
  |   ^
```
warning: unused-argument
Unused argument: `glib`.
Near pkgs/applications/networking/insync/v3.nix:7:3:
```
  |
7 | , glib
  |   ^
```
kdevelop:

warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
kdevelop-unwrapped:

warning: unused-argument
Unused argument: `qtbase`.
Near pkgs/applications/editors/kdevelop5/kdevelop.nix:3:54:
```
  |
3 | , qtquickcontrols, qtwebkit, qttools, kde-cli-tools, qtbase
  |                                                      ^
```
kdev-php:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/kdevelop5/kdev-php.nix:22:5:
```
   |
22 |     license = [ licenses.gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

kdev-python:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/kdevelop5/kdev-python.nix:26:5:
```
   |
26 |     license = [ licenses.gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

kexi:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/office/kexi/default.nix:55:5:
```
   |
55 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/office/kexi/default.nix:55:5:
```
   |
55 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.akonadi-calendar:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-calendar.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-calendar.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.akonadiconsole:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadiconsole.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadiconsole.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadiconsole.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.akonadi-contacts:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-contacts.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-contacts.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.akonadi-import-wizard:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akonadi-import-wizard.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2Plus lgpl21Plus fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.akregator:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akregator.nix:15:5:
```
   |
15 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akregator.nix:15:5:
```
   |
15 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/akregator.nix:15:5:
```
   |
15 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.calendarsupport:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/calendarsupport.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/calendarsupport.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/calendarsupport.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.eventviews:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/eventviews.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/eventviews.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/eventviews.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.incidenceeditor:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/incidenceeditor.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/incidenceeditor.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/incidenceeditor.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kaddressbook:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kaddressbook.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kaddressbook.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kaddressbook.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kalarm:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kalarm.nix:22:5:
```
   |
22 |     license = with lib.licenses; [ gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kde-cli-tools:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kdepim-runtime:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdepim-runtime/default.nix:14:5:
```
   |
14 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdepim-runtime/default.nix:14:5:
```
   |
14 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdepim-runtime/default.nix:14:5:
```
   |
14 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kdeplasma-addons:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kgpg:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kgpg.nix:21:5:
```
   |
21 |     license = [ lib.licenses.gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.khotkeys:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kinfocenter:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kmail-account-wizard:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmail-account-wizard.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmail-account-wizard.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmail-account-wizard.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kmail:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmail.nix:16:5:
```
   |
16 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmail.nix:16:5:
```
   |
16 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmail.nix:16:5:
```
   |
16 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kmailtransport:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmailtransport.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmailtransport.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kmailtransport.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kmenuedit:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.knotes:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/kde/default.nix:48:9:
```
   |
48 |         meta = {
   |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: license-missing
Package is missing a license

Near pkgs/applications/kde/default.nix:48:9:
```
   |
48 |         meta = {
   |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

libsForQt5.konqueror:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/konqueror.nix:25:5:
```
   |
25 |     license = with lib.licenses; [ gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/kde/konqueror.nix:26:5:
```
   |
26 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

libsForQt5.kontact:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kontact.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kontact.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kontact.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.korganizer:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/korganizer.nix:16:5:
```
   |
16 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/korganizer.nix:16:5:
```
   |
16 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/korganizer.nix:16:5:
```
   |
16 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kreport:

warning: unclear-gpl
`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/kreport/default.nix:22:5:
```
   |
22 |     license = licenses.lgpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.ksysguard:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kwin-tiling:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/3rdparty/kwin/scripts/tiling.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.libgravatar:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libgravatar.nix:10:5:
```
   |
10 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libgravatar.nix:10:5:
```
   |
10 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libgravatar.nix:10:5:
```
   |
10 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.libkdepim:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libkdepim.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libkdepim.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libkdepim.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.libkgapi:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libkgapi.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libkgapi.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libkgapi.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.libksieve:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libksieve.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libksieve.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/libksieve.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.libksysguard:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.mailcommon:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mailcommon.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mailcommon.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mailcommon.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.mailimporter:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mailimporter.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mailimporter.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mailimporter.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.marble:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/marble.nix:10:3:
```
   |
10 |   meta.license = with lib.licenses; [ lgpl21 gpl3 ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/marble.nix:10:3:
```
   |
10 |   meta.license = with lib.licenses; [ lgpl21 gpl3 ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/kde/default.nix:48:9:
```
   |
48 |         meta = {
   |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

libsForQt5.mbox-importer:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mbox-importer.nix:10:5:
```
   |
10 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mbox-importer.nix:10:5:
```
   |
10 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/mbox-importer.nix:10:5:
```
   |
10 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.pimcommon:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pimcommon.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pimcommon.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pimcommon.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.pim-data-exporter:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pim-data-exporter.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pim-data-exporter.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pim-data-exporter.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.pim-sieve-editor:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pim-sieve-editor.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pim-sieve-editor.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/pim-sieve-editor.nix:11:5:
```
   |
11 |     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.plasma-desktop:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.plasma-disks:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.plasma-vault:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.plasma-workspace:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.powerdevil:

warning: unclear-gpl
`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

qt5Full:

warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
qt5.qtwebengine:

warning: unclear-gpl
`fdl13` is a deprecated license, check if project uses `fdl13Plus` or `fdl13Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:57:5:
```
   |
57 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:57:5:
```
   |
57 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:57:5:
```
   |
57 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unclear-gpl
`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:57:5:
```
   |
57 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/modules/qtwebengine.nix:42:3:
```
   |
42 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
error: no-flags-spaces
`qmakeFlags` cannot contain spaces, please use `qmakeFlagsArray` in Bash.

Near pkgs/development/libraries/qt-5/modules/qtwebengine.nix:153:3:
```
    |
153 |   qmakeFlags = if stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md

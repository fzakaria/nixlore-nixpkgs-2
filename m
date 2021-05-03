From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sip: rename to sip_4, pythonPackages.sip_5: rename to sip
Date: Mon, 03 May 2021 13:10:02 +0000
Message-ID: <121588.c831249388@nixpkgs.nixlore.dev>
In-Reply-To: <121588@nixpkgs.nixlore.dev>
References: <121588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121588#issuecomment-831249388
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121588` at 9cd019eb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- ...

  1 package failed to build:

- hplipWithPlugin <https://gist.github.com/90117e14a29f343c6298d511d528c0ea>

  6 packages skipped due to time constraints:

- appleseed
- gmic-qt-krita
- krita
- qgis
- qgis-unwrapped
- seexpr

  35 packages built successfully:

- calibre
- cura
- curaLulzbot
- curaengine
- flatcam
- frescobaldi
- git-cola
- gns3-gui
- hplip
- inkcut
- labelImg
- openshot-qt
- python38Packages.enaml
- python38Packages.enamlx
- python38Packages.libarcus
- python38Packages.libsavitar
- python38Packages.pykdl
- python38Packages.pynest2d
- python38Packages.pyqt4
- python38Packages.qscintilla-qt5
- python38Packages.sip
- python38Packages.sip_4
- python38Packages.uranium
- python39Packages.enaml
- python39Packages.enamlx
- python39Packages.libarcus
- python39Packages.libsavitar
- python39Packages.pykdl
- python39Packages.pynest2d
- python39Packages.pyqt4
- python39Packages.qscintilla-qt5
- python39Packages.sip
- python39Packages.sip_4
- python39Packages.uranium
- tortoisehg

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121588` at 9cd019eb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- ...

  6 packages skipped due to time constraints:

- appleseed
- gmic-qt-krita
- krita
- qgis
- qgis-unwrapped
- seexpr

  37 packages built successfully:

- calibre
- cura
- curaLulzbot
- curaengine
- flatcam
- frescobaldi
- git-cola
- gns3-gui
- hplip
- hplipWithPlugin
- inkcut
- inkscape-extensions.inkcut
- labelImg
- openshot-qt
- python38Packages.enaml
- python38Packages.enamlx
- python38Packages.libarcus
- python38Packages.libsavitar
- python38Packages.pykdl
- python38Packages.pynest2d
- python38Packages.pyqt4
- python38Packages.qscintilla-qt5
- python38Packages.sip
- python38Packages.sip_4
- python38Packages.uranium
- python39Packages.enaml
- python39Packages.enamlx
- python39Packages.libarcus
- python39Packages.libsavitar
- python39Packages.pykdl
- python39Packages.pynest2d
- python39Packages.pyqt4
- python39Packages.qscintilla-qt5
- python39Packages.sip
- python39Packages.sip_4
- python39Packages.uranium
- tortoisehg

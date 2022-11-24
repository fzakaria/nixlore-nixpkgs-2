From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Thu, 24 Nov 2022 13:29:26 +0000
Message-ID: <202015.c1326457752@nixpkgs.nixlore.dev>
In-Reply-To: <202015@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#issuecomment-1326457752
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 202015` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- beamerpresenter
- beamerpresenter-mupdf
- beamerpresenter-poppler
- cutemaze
- gpxsee-qt6
- python310Packages.pyqt6-webengine
- python39Packages.pyqt6-webengine
- qMasterPassword
- qt6.qtwayland
- qt6Packages.qtwayland
- qutebrowser-qt6
- stellarium

  3 packages failed to build:

- python310Packages.pyqt6
- python39Packages.pyqt6
- qt6Packages.qtpbfimageplugin

  38 packages built:

- ladybird
- qt6.qt3d (qt6Packages.qt3d)
- qt6.qt5compat (qt6Packages.qt5compat)
- qt6.qtbase (qt6Packages.qtbase)
- qt6.qtcharts (qt6Packages.qtcharts)
- qt6.qtconnectivity (qt6Packages.qtconnectivity)
- qt6.qtdatavis3d (qt6Packages.qtdatavis3d)
- qt6.qtdeclarative (qt6Packages.qtdeclarative)
- qt6.qtdoc (qt6Packages.qtdoc)
- qt6.qthttpserver (qt6Packages.qthttpserver)
- qt6.qtimageformats (qt6Packages.qtimageformats)
- qt6.qtlanguageserver (qt6Packages.qtlanguageserver)
- qt6.qtlottie (qt6Packages.qtlottie)
- qt6.qtmultimedia (qt6Packages.qtmultimedia)
- qt6.qtnetworkauth (qt6Packages.qtnetworkauth)
- qt6.qtpositioning (qt6Packages.qtpositioning)
- qt6.qtquick3d (qt6Packages.qtquick3d)
- qt6.qtquick3dphysics (qt6Packages.qtquick3dphysics)
- qt6.qtquicktimeline (qt6Packages.qtquicktimeline)
- qt6.qtremoteobjects (qt6Packages.qtremoteobjects)
- qt6.qtscxml (qt6Packages.qtscxml)
- qt6.qtsensors (qt6Packages.qtsensors)
- qt6.qtserialbus (qt6Packages.qtserialbus)
- qt6.qtserialport (qt6Packages.qtserialport)
- qt6.qtshadertools (qt6Packages.qtshadertools)
- qt6.qtspeech (qt6Packages.qtspeech)
- qt6.qtsvg (qt6Packages.qtsvg)
- qt6.qttools (qt6Packages.qttools)
- qt6.qttranslations (qt6Packages.qttranslations)
- qt6.qtvirtualkeyboard (qt6Packages.qtvirtualkeyboard)
- qt6.qtwebchannel (qt6Packages.qtwebchannel)
- qt6.qtwebsockets (qt6Packages.qtwebsockets)
- qt6.qtwebview (qt6Packages.qtwebview)
- qt6Packages.poppler
- qt6Packages.quazip
- unixODBCDrivers.mariadb
- unixODBCDrivers.psql
- unixODBCDrivers.sqlite

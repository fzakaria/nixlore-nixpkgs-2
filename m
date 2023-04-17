From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] qt6: 6.4.3 -> 6.5.0
Date: Mon, 17 Apr 2023 23:30:30 +0000
Message-ID: <224469.c1512234359@nixpkgs.nixlore.dev>
In-Reply-To: <224469@nixpkgs.nixlore.dev>
References: <224469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224469#issuecomment-1512234359
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 224469` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- adwaita-qt6
- adwaita-qt6.dev
- anki
- anki.dist
- anki.doc
- anki.man
- mnemosyne
- mnemosyne.dist
- olive-editor
- python310Packages.pyqt6-webengine
- python310Packages.pyqt6-webengine.dev
- python310Packages.pyqt6-webengine.dist
- python311Packages.pyqt6-webengine
- python311Packages.pyqt6-webengine.dev
- python311Packages.pyqt6-webengine.dist
- qt6.qtwayland
- qt6.qtwayland.dev
- qt6Packages.qtwayland
- qt6Packages.qtwayland.dev
- qutebrowser-qt6
- qutebrowser-qt6.dist
- retext
- retext.dist
- stellarium

  1 package failed to build:

- dolphin-emu

  99 packages built:

- alice-tools-qt6
- bambootracker-qt6
- beamerpresenter (beamerpresenter-mupdf)
- beamerpresenter-poppler
- cutemaze
- gpxsee-qt6
- hydrus
- hydrus.doc
- khoj
- khoj.dist
- ladybird
- nanovna-saver
- nanovna-saver.dist
- pokefinder
- python310Packages.pyqt6
- python310Packages.pyqt6-charts
- python310Packages.pyqt6-charts.dist
- python310Packages.pyqt6.dev
- python310Packages.pyqt6.dist
- python311Packages.pyqt6
- python311Packages.pyqt6-charts
- python311Packages.pyqt6-charts.dist
- python311Packages.pyqt6.dev
- python311Packages.pyqt6.dist
- qalculate-qt
- qt6.qt3d (qt6Packages.qt3d)
- qt6.qt3d.dev (qt6Packages.qt3d.dev)
- qt6.qt5compat (qt6Packages.qt5compat)
- qt6.qt5compat.dev (qt6Packages.qt5compat.dev)
- qt6.qtbase (qt6Packages.qtbase)
- qt6.qtbase.dev (qt6Packages.qtbase.dev)
- qt6.qtcharts (qt6Packages.qtcharts)
- qt6.qtcharts.dev (qt6Packages.qtcharts.dev)
- qt6.qtconnectivity (qt6Packages.qtconnectivity)
- qt6.qtconnectivity.dev (qt6Packages.qtconnectivity.dev)
- qt6.qtdatavis3d (qt6Packages.qtdatavis3d)
- qt6.qtdatavis3d.dev (qt6Packages.qtdatavis3d.dev)
- qt6.qtdeclarative (qt6Packages.qtdeclarative)
- qt6.qtdeclarative.dev (qt6Packages.qtdeclarative.dev)
- qt6.qtdoc (qt6Packages.qtdoc)
- qt6.qtgrpc (qt6Packages.qtgrpc)
- qt6.qtgrpc.dev (qt6Packages.qtgrpc.dev)
- qt6.qthttpserver (qt6Packages.qthttpserver)
- qt6.qthttpserver.dev (qt6Packages.qthttpserver.dev)
- qt6.qtimageformats (qt6Packages.qtimageformats)
- qt6.qtimageformats.dev (qt6Packages.qtimageformats.dev)
- qt6.qtlanguageserver (qt6Packages.qtlanguageserver)
- qt6.qtlanguageserver.dev (qt6Packages.qtlanguageserver.dev)
- qt6.qtlocation (qt6Packages.qtlocation)
- qt6.qtlocation.dev (qt6Packages.qtlocation.dev)
- qt6.qtlottie (qt6Packages.qtlottie)
- qt6.qtlottie.dev (qt6Packages.qtlottie.dev)
- qt6.qtmultimedia (qt6Packages.qtmultimedia)
- qt6.qtmultimedia.dev (qt6Packages.qtmultimedia.dev)
- qt6.qtnetworkauth (qt6Packages.qtnetworkauth)
- qt6.qtnetworkauth.dev (qt6Packages.qtnetworkauth.dev)
- qt6.qtpositioning (qt6Packages.qtpositioning)
- qt6.qtpositioning.dev (qt6Packages.qtpositioning.dev)
- qt6.qtquick3d (qt6Packages.qtquick3d)
- qt6.qtquick3d.dev (qt6Packages.qtquick3d.dev)
- qt6.qtquick3dphysics (qt6Packages.qtquick3dphysics)
- qt6.qtquick3dphysics.dev (qt6Packages.qtquick3dphysics.dev)
- qt6.qtquickeffectmaker (qt6Packages.qtquickeffectmaker)
- qt6.qtquickeffectmaker.dev (qt6Packages.qtquickeffectmaker.dev)
- qt6.qtquicktimeline (qt6Packages.qtquicktimeline)
- qt6.qtquicktimeline.dev (qt6Packages.qtquicktimeline.dev)
- qt6.qtremoteobjects (qt6Packages.qtremoteobjects)
- qt6.qtremoteobjects.dev (qt6Packages.qtremoteobjects.dev)
- qt6.qtscxml (qt6Packages.qtscxml)
- qt6.qtscxml.dev (qt6Packages.qtscxml.dev)
- qt6.qtsensors (qt6Packages.qtsensors)
- qt6.qtsensors.dev (qt6Packages.qtsensors.dev)
- qt6.qtserialbus (qt6Packages.qtserialbus)
- qt6.qtserialbus.dev (qt6Packages.qtserialbus.dev)
- qt6.qtserialport (qt6Packages.qtserialport)
- qt6.qtserialport.dev (qt6Packages.qtserialport.dev)
- qt6.qtshadertools (qt6Packages.qtshadertools)
- qt6.qtshadertools.dev (qt6Packages.qtshadertools.dev)
- qt6.qtspeech (qt6Packages.qtspeech)
- qt6.qtspeech.dev (qt6Packages.qtspeech.dev)
- qt6.qtsvg (qt6Packages.qtsvg)
- qt6.qtsvg.dev (qt6Packages.qtsvg.dev)
- qt6.qttools (qt6Packages.qttools)
- qt6.qttools.dev (qt6Packages.qttools.dev)
- qt6.qttranslations (qt6Packages.qttranslations)
- qt6.qttranslations.dev (qt6Packages.qttranslations.dev)
- qt6.qtvirtualkeyboard (qt6Packages.qtvirtualkeyboard)
- qt6.qtvirtualkeyboard.dev (qt6Packages.qtvirtualkeyboard.dev)
- qt6.qtwebchannel (qt6Packages.qtwebchannel)
- qt6.qtwebchannel.dev (qt6Packages.qtwebchannel.dev)
- qt6.qtwebsockets (qt6Packages.qtwebsockets)
- qt6.qtwebsockets.dev (qt6Packages.qtwebsockets.dev)
- qt6.qtwebview (qt6Packages.qtwebview)
- qt6.qtwebview.dev (qt6Packages.qtwebview.dev)
- qt6Packages.poppler
- qt6Packages.poppler.dev
- qt6Packages.qtpbfimageplugin
- qt6Packages.quazip
- qt6Packages.quazip.dev

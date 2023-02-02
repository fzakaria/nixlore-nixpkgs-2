From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: don't retain cmake as a runtime dependency
Date: Thu, 02 Feb 2023 01:28:14 +0000
Message-ID: <213640.r1280142485@nixpkgs.nixlore.dev>
In-Reply-To: <213640@nixpkgs.nixlore.dev>
References: <213640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213640#pullrequestreview-1280142485
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 213640` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- obs-studio-plugins.obs-hyperion

  95 packages built:

- adwaita-qt6
- beamerpresenter (beamerpresenter-mupdf)
- beamerpresenter-poppler
- calcmysky
- calibre
- copyq
- cudaPackages.nsight_compute
- cutemaze
- dolphin-emu-beta
- duckstation
- fcitx5-chinese-addons
- fcitx5-configtool
- fcitx5-unikey
- fcitx5-with-addons
- gpxsee-qt6
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- jami-client
- ladybird
- libsForQt5.fcitx5-qt (plasma5Packages.fcitx5-qt)
- maestral-gui
- mediaelch-qt6
- mozillavpn
- obs-studio
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.wlrobs
- pokefinder
- prismlauncher
- python310Packages.pyqt6
- python310Packages.pyqt6-webengine
- python311Packages.pyqt6
- python311Packages.pyqt6-webengine
- qMasterPassword
- qalculate-qt
- qgnomeplatform-qt6
- qmmp
- qt6.full (qt6Packages.full)
- qt6.qmake (qt6Packages.qmake)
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
- qt6.qtwayland (qt6Packages.qtwayland)
- qt6.qtwebchannel (qt6Packages.qtwebchannel)
- qt6.qtwebengine (qt6Packages.qtwebengine)
- qt6.qtwebsockets (qt6Packages.qtwebsockets)
- qt6.qtwebview (qt6Packages.qtwebview)
- qt6Packages.kcoreaddons
- qt6Packages.poppler
- qt6Packages.qtpbfimageplugin
- qt6Packages.quazip
- qt6Packages.qxlsx
- qutebrowser-qt6
- retext
- stellarium
- tdesktop
- zeal-qt6
- zint

Reviewed-by: NickCao <NickCao@users.noreply.github.com>

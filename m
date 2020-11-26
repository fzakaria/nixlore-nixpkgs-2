From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtox: Fix compilation on darwin
Date: Thu, 26 Nov 2020 20:06:24 +0000
Message-ID: <105065.c734462606@nixpkgs.nixlore.dev>
In-Reply-To: <105065@nixpkgs.nixlore.dev>
References: <105065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105065#issuecomment-734462606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105065` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  73 packages marked as broken and skipped:

- almanah
- aravis
- balsa
- cq-editor
- falkon
- fgallery
- firefox-esr-78-unwrapped
- firefox-unwrapped
- firefoxPackages.firefox
- firefoxPackages.firefox-esr-78
- fractal
- frescobaldi
- gmic-qt-krita
- gnome-podcasts
- gnome-recipes
- gnome3.nautilus-python
- gnome3.webkitgtk
- gnvim
- gnvim-unwrapped
- gtkd
- haskellPackages.reflex-dom
- haskellPackages.webkit2gtk3-javascriptcore
- kicad-small
- kicad-unstable-small
- liquidsoap
- luakit
- mate.atril
- mate.mate-user-guide
- mavproxy
- multibootusb
- newsflash
- onboard
- picard
- python27Packages.foxdot
- python27Packages.imantics
- python27Packages.pyglet
- python27Packages.pytmx
- python27Packages.remotecv
- python27Packages.vidstab
- python27Packages.wxPython_4_0
- python37Packages.baselines
- python37Packages.caffe
- python37Packages.foxdot
- python37Packages.gym
- python37Packages.kicad
- python37Packages.mask-rcnn
- python37Packages.optuna
- python37Packages.pyglet
- python37Packages.pytmx
- python37Packages.rl-coach
- python37Packages.roboschool
- python37Packages.wxPython_4_0
- python37Packages.wxPython_4_1
- python38Packages.caffe
- python38Packages.foxdot
- python38Packages.gym
- python38Packages.kicad
- python38Packages.mask-rcnn
- python38Packages.pyglet
- python38Packages.pytmx
- python38Packages.roboschool
- python38Packages.wxPython_4_0
- python38Packages.wxPython_4_1
- radiotray-ng
- rednotebook
- run-scaled
- saga
- setzer
- surf
- vuze
- webkitgtk
- xulrunner
- yaxg

  73 packages failed to build:

- anki
- caffe
- facedetect
- ffmpeg-full
- frei0r
- ghostwriter
- gimpPlugins.gmic
- gmic
- gmic-qt
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- handbrake
- haskellPackages.opencv
- haskellPackages.opencv-extra
- hydron
- hydrus
- keybase
- manim
- mellowplayer
- mnemosyne
- mopidy-iris
- mopidy-local
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-musicbox-webclient
- mopidy-somafm
- mopidy-soundcloud
- mopidy-spotify-tunigo
- mopidy-tunein
- mopidy-youtube
- nomacs
- olive-editor
- opencv (opencv4)
- opencv3 (opencv3WithoutCuda)
- pithos
- python-qt
- python27Packages.imutils
- python27Packages.opencv (python27Packages.opencv4)
- python27Packages.opencv3
- python27Packages.pydub
- python27Packages.pyqtwebengine
- python37Packages.imagecorruptions
- python37Packages.imantics
- python37Packages.imutils
- python37Packages.opencv3
- python37Packages.opencv4
- python37Packages.pydub
- python37Packages.pyqtwebengine
- python37Packages.stytra
- python37Packages.vidstab
- python38Packages.imagecorruptions
- python38Packages.imantics
- python38Packages.imutils
- python38Packages.opencv3
- python38Packages.opencv4
- python38Packages.pydub
- python38Packages.pyqtwebengine
- python38Packages.stytra
- python38Packages.vidstab
- qsyncthingtray
- qt5.qtwebengine (qt512.qtwebengine)
- qt5.qtwebview (qt512.qtwebview)
- qt514.qtwebengine
- qt514.qtwebview
- qt515.qtwebengine
- qt515.qtwebview
- qutebrowser
- sayonara
- sl1-to-photon
- termplay
- webmacs

  1 package built:

- qtox

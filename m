From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: 0.5.10 -> 0.5.11
Date: Wed, 08 Sep 2021 15:54:04 +0000
Message-ID: <137093.c915361081@nixpkgs.nixlore.dev>
In-Reply-To: <137093@nixpkgs.nixlore.dev>
References: <137093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137093#issuecomment-915361081
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137093` at 68178096 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- easyeffects
- gtkd
- odpdown
- poedit
- pulseeffects-legacy
- termplay
- tilix

  1 package failed to build:

- ib-controller <https://gist.github.com/ae2afaa6ad3d0162f6e8714b26b00ead>

  210 packages skipped due to time constraints:

- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- aravis
- astroid
- audacious (audaciousQt5)
- balsa
- bookworm
- bubblemail
- ...

  94 packages built successfully:

- audio-recorder
- baresip
- brasero
- brasero-original
- byzanz
- cozy
- enlightenment.rage
- evince (gnome.evince)
- farstream
- fcitx5-gtk
- fcitx5-with-addons
- gajim
- gcompris
- gmrender-resurrect
- gnome-network-displays
- gnome.gnome-chess
- gnome.gnome-sound-recorder
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- gtk4
- helvum
- kaidan
- kooha
- libadwaita
- libopenmpt
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt512.phonon-backend-gstreamer
- libsForQt514.phonon-backend-gstreamer
- lollypop
- mailnag
- megapixels
- mopidy-iris
- mopidy-local
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-musicbox-webclient
- mopidy-podcast
- mopidy-scrobbler
- mopidy-somafm
- mopidy-soundcloud
- mopidy-subidy
- mopidy-tunein
- mopidy-youtube
- mousai
- notejot
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- picard
- pidgin
- pidgin-carbons
- pidgin-indicator
- pidgin-latex
- pidgin-mra
- pidgin-msn-pecan
- pidgin-opensteamworks
- pidgin-osd
- pidgin-otr
- pidgin-sipe
- pidgin-skypeweb
- pidgin-window-merge
- pidgin-xmpp-receipts
- pithos
- pitivi
- purple-discord
- purple-facebook
- purple-hangouts
- purple-lurch
- purple-matrix
- purple-mm-sms
- purple-plugin-pack
- purple-slack
- purple-vk-plugin
- purple-xmpp-http-upload
- python38Packages.kivy
- python39Packages.kivy
- qt-video-wlr
- qutebrowser
- qxmpp
- recapp
- rpiplay
- run-scaled
- sound-juicer
- telepathy-farstream
- telepathy-haze
- toxprpl
- xfce.parole
- xpra
- yaxg

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137093` at 68178096 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- odpdown
- termplay

  311 packages skipped due to time constraints:

- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- areca
- astroid
- audacious (audaciousQt5)
- authenticator
- aws-workspaces
- balsa
- ...

  51 packages built successfully:

- aravis
- audio-recorder
- baresip
- brasero
- brasero-original
- byzanz
- cozy
- enlightenment.rage
- evince (gnome.evince)
- farstream
- gcompris
- gmrender-resurrect
- gnome-network-displays
- gnome-podcasts
- gnome.gnome-sound-recorder
- gnome.rygel
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- gtk4
- kaidan
- libadwaita
- libopenmpt
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt512.phonon-backend-gstreamer
- libsForQt514.phonon-backend-gstreamer
- lollypop
- mailnag
- pantheon.elementary-camera
- pantheon.elementary-music
- pantheon.elementary-videos
- parlatype
- pithos
- pitivi
- pragha
- python38Packages.kivy
- python39Packages.kivy
- qt-video-wlr
- qutebrowser
- qxmpp
- radiotray-ng
- recapp
- rpiplay
- sound-juicer
- transcribe
- vokoscreen-ng
- xfce.parole
- xpra

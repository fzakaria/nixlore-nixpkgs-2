From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srt: 1.4.2 -> 1.4.3
Date: Wed, 23 Jun 2021 12:43:12 +0000
Message-ID: <127890.c866802509@nixpkgs.nixlore.dev>
In-Reply-To: <127890@nixpkgs.nixlore.dev>
References: <127890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127890#issuecomment-866802509
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127890` at 951939e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- gtkd
- odpdown
- pulseeffects-legacy
- pulseeffects-pw
- termplay
- tilix
- yaxg

  228 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- astroid
- audio-recorder
- balsa
- bookworm
- bubblemail
- ...

  90 packages built successfully:

- baresip
- brasero
- brasero-original
- enlightenment.rage
- evince (gnome.evince)
- farstream
- fcitx5-gtk
- fcitx5-with-addons
- ffmpeg-full
- gajim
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
- imagination
- kaidan
- kooha
- libadwaita
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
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
- pidgin-latex
- pidgin-mra
- pidgin-msn-pecan
- pidgin-opensteamworks
- pidgin-osd
- pidgin-otr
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
- purple-slack
- purple-xmpp-http-upload
- python38Packages.gym
- python38Packages.moderngl-window
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.pytmx
- python39Packages.gym
- python39Packages.moderngl-window
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pytmx
- qt-video-wlr
- qutebrowser
- qxmpp
- recapp
- skype4pidgin
- sound-juicer
- srt
- srt-live-server
- telepathy-farstream
- telepathy-haze
- toxprpl

--------

Result of `nixpkgs-review pr 127890` at dea84b1e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- odpdown
- oven-media-engine
- termplay
- yaxg

  1 package failed to build:

- libadwaita <https://gist.github.com/337fb3e38017f2fff8bc258ca87cb2cf>

  330 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- areca
- astroid
- authenticator
- aws-workspaces
- azureus
- ...

  48 packages built successfully:

- audio-recorder
- baresip
- brasero
- brasero-original
- byzanz
- evince (gnome.evince)
- farstream
- ffmpeg-full
- gcompris
- gmrender-resurrect
- gnome-network-displays
- gnome.gnome-sound-recorder
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- gtk4
- handbrake
- imagination
- kaidan
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt512.phonon-backend-gstreamer
- libsForQt514.kamoso
- libsForQt514.phonon-backend-gstreamer
- lollypop
- mailnag
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- pithos
- pitivi
- python38Packages.pydub
- python38Packages.pyglet
- python39Packages.pydub
- python39Packages.pyglet
- qt-video-wlr
- qutebrowser
- qxmpp
- recapp
- restream
- sound-juicer
- srt
- srt-live-server
- transcribe
- xfce.parole
- xpra

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

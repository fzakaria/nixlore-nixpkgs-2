From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcaca: refactor
Date: Fri, 16 Apr 2021 22:36:21 +0000
Message-ID: <119662.c821651419@nixpkgs.nixlore.dev>
In-Reply-To: <119662@nixpkgs.nixlore.dev>
References: <119662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119662#issuecomment-821651419
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119662` at f3186411 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- libsForQt512.dragon
- libsForQt512.elisa
- libsForQt512.kamoso
- libsForQt512.kdenlive
- libsForQt512.krdc
- libsForQt512.soundkonverter
- libsForQt514.elisa
- ...

  2 packages failed to build:

- adom <https://gist.github.com/1d6234c58c9512401ea68ca2335d1977>
- xneur <https://gist.github.com/797d99763f25f8152806cd789ad6ebf0>

  269 packages skipped due to time constraints:

- MIDIVisualizer
- Sylk
- adapta-gtk-theme
- ahoviewer
- anki-bin
- ankisyncd
- appimage-run
- apple-music-electron
- aravis
- beets
- ...

  65 packages built successfully:

- alarm-clock-applet
- anki
- audio-recorder
- baresip
- brasero
- brasero-original
- bubblemail
- byzanz
- cozy
- devede
- farstream
- ffmpeg-full
- freerdp (freerdpUnstable)
- frostwire
- gen-oath-safe
- gmrender-resurrect
- gnome-network-displays
- gnome3.cheese
- gnome3.gnome-music
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-sound-recorder
- gnome3.totem
- yelp (gnome3.yelp)
- gopro
- gradio
- gscrabble
- gspeech
- gst_all_1.gst-plugins-good
- haskellPackages.mplayer-spot
- kazam
- libcaca
- libextractor
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt514.phonon-backend-gstreamer
- lollypop
- luakit
- lutris-unwrapped
- mailnag
- mailnagWithPlugins
- mplayer
- mpv
- mpv-unwrapped
- mpvScripts.mpris
- nyxt
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- peek
- picard
- pidgin
- pithos
- python38Packages.pydub
- python38Packages.pyglet
- python39Packages.pydub
- python39Packages.pyglet
- qt-video-wlr
- qutebrowser
- rapid-photo-downloader
- sound-juicer
- spice-gtk
- toilet
- uget
- vcs
- vocal
- whatsapp-for-linux

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119662` at f3186411 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- devede
- gmtk
- gnome3.gnome-books
- gnome3.gnome-documents
- gnome_mplayer
- gnunet-gtk
- gopro
- haskellPackages.mplayer-spot
- libsForQt512.dragon
- libsForQt512.elisa
- ...

  192 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- ahoviewer
- ankisyncd
- aravis
- baresip
- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- ...

  58 packages built successfully:

- alarm-clock-applet
- anki
- audio-recorder
- brasero
- brasero-original
- bubblemail
- byzanz
- cozy
- evince (gnome3.evince)
- farstream
- ffmpeg-full
- freerdp (freerdpUnstable)
- gen-oath-safe
- gmrender-resurrect
- gnome-network-displays
- gnome3.cheese
- gnome3.gnome-music
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-sound-recorder
- gnome3.sushi
- gnome3.totem
- yelp (gnome3.yelp)
- gradio
- gscrabble
- gspeech
- gst_all_1.gst-plugins-good
- kazam
- libcaca
- libextractor
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt514.phonon-backend-gstreamer
- lollypop
- luakit
- mailnag
- mailnagWithPlugins
- mpv-unwrapped
- mpvScripts.mpris
- nyxt
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- peek
- picard
- pidgin
- pithos
- python38Packages.pydub
- python38Packages.pyglet
- python39Packages.pydub
- python39Packages.pyglet
- qt-video-wlr
- qutebrowser
- rapid-photo-downloader
- sound-juicer
- spice-gtk
- toilet
- uget
- vocal
- xneur

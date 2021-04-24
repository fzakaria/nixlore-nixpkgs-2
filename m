From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 2.0.6 -> 2.2.0
Date: Sat, 24 Apr 2021 20:57:21 +0000
Message-ID: <120560.c826152412@nixpkgs.nixlore.dev>
In-Reply-To: <120560@nixpkgs.nixlore.dev>
References: <120560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120560#issuecomment-826152412
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120560` at 25e217b4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  26 packages marked as broken and skipped:

- beret
- frogatto
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- gtkd
- impressive
- libsForQt512.dragon
- libsForQt512.elisa
- libsForQt512.kamoso
- ...

  2 packages failed to build:

- lincity_ng <https://gist.github.com/9ccffa8ac586fc19b2e78d5fa67b744e>
- tennix <https://gist.github.com/fef2fdfbf4fb7828a8b9e1ff8b83e1a3>

  335 packages skipped due to time constraints:

- _1oom
- _20kly
- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- asc
- astroid
- audacious (audaciousQt5)
- balsa
- ...

  78 packages built successfully:

- SDL2_mixer
- SDL_mixer
- abuse
- audio-recorder
- augustus
- ballAndPaddle
- baresip
- brasero
- brasero-original
- byzanz
- cdogs-sdl
- chromium-bsu
- cuyo
- devilutionx
- enlightenment.rage
- evince (gnome3.evince)
- farstream
- fluidsynth
- freedroid
- gav
- gl117
- gmrender-resurrect
- gnome-network-displays
- gnujump
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- guile-sdl2
- haskellPackages.SDL-mixer
- haskellPackages.sdl2-mixer
- instead
- jumpnbump
- kmetronome
- lbreakout2
- libsForQt5.drumstick (libsForQt515.drumstick ,plasma5Packages.drumstick)
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.minuet (libsForQt515.minuet ,plasma5Packages.minuet)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-gstreamer
- libsForQt512.phonon-backend-vlc
- libsForQt514.kamoso
- libsForQt514.phonon-backend-gstreamer
- libsForQt514.phonon-backend-vlc
- libvlc
- ltris
- mailnag
- mamba
- mar1d
- meritous
- njam
- nxengine-evo
- onscripter-en
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- pinball
- pithos
- pitivi
- python38Packages.pygame
- python38Packages.pysdl2
- python39Packages.pygame
- python39Packages.pysdl2
- qt-video-wlr
- qutebrowser
- rili
- sfrotz
- sound-juicer
- t4kcommon
- taisei
- teetertorture
- toppler
- trackballs
- tuxtype
- vectoroids
- xfce.parole

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120560` at 25e217b4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages marked as broken and skipped:

- beret
- frogatto
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- impressive
- libsForQt512.dragon
- libsForQt512.elisa
- libsForQt512.kamoso
- libsForQt512.kdenlive
- ...

  2 packages failed to build:

- lincity_ng <https://gist.github.com/18ece0fb30ebe41e8888d2c837cecd38>
- worldofgoo <https://gist.github.com/bd05e36db959658ba08a1f6416636ec7>

  449 packages skipped due to time constraints:

- Sylk
- _1oom
- _20kly
- adapta-gtk-theme
- almanah
- anki-bin
- apostrophe
- appimage-run
- apple-music-electron
- aravis
- ...

  82 packages built successfully:

- SDL2_mixer
- SDL_mixer
- abbaye-des-morts
- abuse
- audio-recorder
- ballAndPaddle
- baresip
- brasero
- brasero-original
- byzanz
- calf
- cdogs-sdl
- chromium-bsu
- cuyo
- devilutionx
- egoboo
- enlightenment.rage
- evince (gnome3.evince)
- farstream
- fluidsynth
- freedroid
- gav
- gl117
- gmrender-resurrect
- gnome-network-displays
- gnujump
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- guile-sdl
- haskellPackages.SDL-mixer
- haskellPackages.sdl2-mixer
- instead
- jumpnbump
- kmetronome
- lbreakout2
- libsForQt5.drumstick (libsForQt515.drumstick ,plasma5Packages.drumstick)
- libsForQt5.minuet (libsForQt515.minuet ,plasma5Packages.minuet)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc
- libsForQt514.phonon-backend-gstreamer
- libsForQt514.phonon-backend-vlc
- libsForQt514.soundkonverter
- libvlc
- ltris
- mailnag
- mamba
- mar1d
- meritous
- njam
- nxengine-evo
- onscripter-en
- opendune
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- pinball
- pithos
- pitivi
- prboom
- python38Packages.pygame
- python38Packages.pysdl2
- python39Packages.pygame
- python39Packages.pysdl2
- qt-video-wlr
- qutebrowser
- rili
- rrootage
- sfrotz
- sound-juicer
- t4kcommon
- taisei
- teetertorture
- tennix
- toppler
- trackballs
- tuxtype
- ultrastardx
- vectoroids

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

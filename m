From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 2.0.6 -> 2.2.0
Date: Mon, 03 May 2021 07:06:25 +0000
Message-ID: <121565.c831067024@nixpkgs.nixlore.dev>
In-Reply-To: <121565@nixpkgs.nixlore.dev>
References: <121565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121565#issuecomment-831067024
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121565` at 171f0f79 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  28 packages marked as broken and skipped:

- beret
- frogatto
- gnome3.gnome-books
- gnome3.gnome-documents
- gtkd
- hunter
- impressive
- libsForQt512.dragon
- libsForQt512.elisa
- libsForQt512.kamoso
- ...

  2 packages failed to build:

- lincity_ng <https://gist.github.com/4a63f885cf687cad044e2a3921d66d89>
- tennix <https://gist.github.com/ff7374e0d96b506085da69f813ba61cc>

  335 packages skipped due to time constraints:

- _1oom
- _20kly
- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- ardour_5
- asc
- astroid
- audacious (audaciousQt5)
- ...

  87 packages built successfully:

- SDL2_mixer
- SDL_mixer
- abuse
- audio-recorder
- augustus
- ballAndPaddle
- baresip
- blobwars
- brasero
- brasero-original
- byzanz
- cdogs-sdl
- chromium-bsu
- csound
- cuyo
- devilutionx
- enlightenment.rage
- evince (gnome3.evince)
- farstream
- faust2csound
- fluidsynth (fluidsynth_2)
- fluidsynth_1
- freedink
- freedroid
- frozen-bubble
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
- libsForQt514.drumstick
- libsForQt514.kamoso
- libsForQt514.minuet
- libsForQt514.phonon-backend-gstreamer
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
- perl532Packages.SDL
- pinball
- pithos
- pitivi
- python38Packages.pygame
- python38Packages.pysdl2
- python39Packages.pygame
- python39Packages.pygame_sdl2
- python39Packages.pysdl2
- qt-video-wlr
- qutebrowser
- rili
- sfrotz
- solfege
- sound-juicer
- t4kcommon
- taisei
- teetertorture
- toppler
- trackballs
- tuxpaint
- tuxtype
- vectoroids
- vmpk
- xfce.parole

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121565` at 171f0f79 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages marked as broken and skipped:

- beret
- frogatto
- gnome3.gnome-books
- gnome3.gnome-documents
- hyper-haskell
- impressive
- libsForQt512.dragon
- libsForQt512.elisa
- libsForQt512.kamoso
- libsForQt512.kdenlive
- ...

  2 packages failed to build:

- lincity_ng <https://gist.github.com/a7d726918e487e13925e82148a112e4c>
- worldofgoo <https://gist.github.com/ccb21463e7ee60f439869a71a46f6092>

  463 packages skipped due to time constraints:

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

  81 packages built successfully:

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
- csound
- cuyo
- devilutionx
- egoboo
- enlightenment.rage
- evince (gnome3.evince)
- farstream
- faust2csound
- fluidsynth (fluidsynth_2)
- fluidsynth_1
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
- haskellPackages.SDL-mixer
- haskellPackages.sdl2-mixer
- hunter
- instead
- jumpnbump
- kmetronome
- lbreakout2
- libsForQt5.drumstick (libsForQt515.drumstick ,plasma5Packages.drumstick)
- libsForQt5.minuet (libsForQt515.minuet ,plasma5Packages.minuet)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt514.phonon-backend-gstreamer
- libsForQt514.phonon-backend-vlc
- libvlc
- ltris
- mailnag
- mamba
- mar1d
- meritous
- methane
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
- solfege
- sound-juicer
- t4kcommon
- teetertorture
- tennix
- toppler
- ultrastardx
- vectoroids

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

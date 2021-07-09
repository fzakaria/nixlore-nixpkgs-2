From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CP2K: init at 8.2.0
Date: Fri, 09 Jul 2021 00:05:07 +0000
Message-ID: <129662.c876818786@nixpkgs.nixlore.dev>
In-Reply-To: <129662@nixpkgs.nixlore.dev>
References: <129662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129662#issuecomment-876818786
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129662` at 94089762 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  85 packages marked as broken and skipped:

- airtame
- ams-lv2
- asymptote
- betaflight-configurator
- blastem
- bless
- devede
- dvd-slideshow
- easyeffects
- emuflight-configurator
- exodus
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- forge
- globulation2
- gmtk
- gnome_mplayer
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- gopro
- grass
- gtkd
- impressive
- julia
- julia-lts
- julia_10
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- libvmi
- mame
- natron
- obs-studio-plugins.obs-ndi
- odpdown
- openems
- openrw
- pcsxr
- photoflow
- processing
- pulseeffects-legacy
- python38Packages.caffe
- python38Packages.foxdot
- python38Packages.pygmt
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.caffe
- python39Packages.foxdot
- python39Packages.pygmt
- python39Packages.python-csxcad
- python39Packages.python-openems
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qlandkartegt
- qubes-core-vchan-xen
- ring-daemon
- siril
- sonic-pi
- split2flac
- spotifywm
- spring
- springLobby
- stepmania
- termplay
- tilix
- tvheadend
- twinkle
- vbam
- vcs
- vp
- xsw
- zandronum
- zgv

  4 packages failed to build:

- libsForQt512.prison <https://gist.github.com/b20c030ecacc8a2c5c2c270b8fcdd8c3>
- ocenaudio <https://gist.github.com/3461a42c54e09bfd63968aa672a9de0a>
- photivo <https://gist.github.com/6db504c576c1ae5420ef901480bd93a8>
- vcv-rack <https://gist.github.com/2bc362ffe521d15fa0e9048d0e525134>

  2381 packages skipped due to time constraints:

- EmptyEpsilon
- MIDIVisualizer
- MMA
- SDL2_gfx
- SDL_Pango
- SDL_gfx
- SDL_gpu
- SDL_mixer
- SDL_sound
- SDL_stretch
- ...

  56 packages built successfully:

- SDL
- SDL2
- SDL2_image
- SDL2_mixer
- SDL2_net
- SDL2_ttf
- SDL_image
- SDL_net
- SDL_ttf
- chromaprint
- directfb
- ffmpeg (ffmpeg_4)
- fftw
- fftwFloat (fftwSinglePrec)
- fftwLongDouble
- fluidsynth
- gsound (gnome.gsound)
- libcanberra-gtk2 (gnome2.libcanberra-gtk2)
- gst_all_1.gst-libav
- hackrf
- libao
- libcanberra (libcanberra_kde)
- libcanberra-gtk3
- libebur128
- libmikmod
- libofa
- libpulseaudio (libpulseaudio-vanilla)
- libsForQt5.knotifications (libsForQt515.knotifications ,plasma5Packages.knotifications)
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.phonon (libsForQt515.phonon ,plasma5Packages.phonon)
- libsForQt5.prison (libsForQt515.prison ,plasma5Packages.prison)
- libsForQt512.phonon
- libsForQt514.knotifications
- libsForQt514.kwallet
- libsForQt514.phonon
- libsForQt514.prison
- libshout
- miniaudicle
- openal (openalSoft)
- pcaudiolib
- pipewire_0_2
- pulsemixer
- youtube-dl (python38Packages.youtube-dl)
- qrencode
- rtaudio
- rubberband
- smpeg
- smpeg2
- soapyaudio
- soapyhackrf
- sonic
- speex
- speexdsp
- vorbis-tools
- xine-lib
- zita-convolver

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129662` at 94089762 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  51 packages marked as broken and skipped:

- airtame
- blastem
- clickshare-csc1
- dvd-slideshow
- epsxe
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- gnash
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- googleearth-pro
- grass
- impressive
- jboss
- julia
- julia-lts
- julia_10
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- natron
- odpdown
- openrw
- oven-media-engine
- pcsxr
- pig
- ring-daemon
- spark
- stepmania
- termplay
- tvheadend
- twinkle
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- vp
- xsw
- zgv

  4 packages failed to build:

- adom <https://gist.github.com/4f6721af09bc5926f4b5cef4c5d0d8b0>
- libsForQt512.prison <https://gist.github.com/563bd4b2a04b6f1fe089392d97d15908>
- ocenaudio <https://gist.github.com/bcd7933321dff44014e8d83314e08b03>
- photivo <https://gist.github.com/57ae3c534b20e411778f7b77ed7e1325>

  3236 packages skipped due to time constraints:

- DisnixWebService
- EmptyEpsilon
- MIDIVisualizer
- MMA
- SDL2_gfx
- SDL_Pango
- SDL_gpu
- SDL_sound
- SDL_stretch
- Sylk
- ...

  71 packages built successfully:

- SDL
- SDL2
- SDL2_image
- SDL2_mixer
- SDL2_net
- SDL2_ttf
- SDL_gfx
- SDL_image
- SDL_mixer
- SDL_net
- SDL_ttf
- aubio
- chromaprint
- cinelerra
- cp2k
- darkice
- directfb
- enpass
- exodus
- ffmpeg (ffmpeg_4)
- fftw
- fftwFloat (fftwSinglePrec)
- fftwLongDouble
- fluidsynth
- gsound (gnome.gsound)
- libcanberra-gtk2 (gnome2.libcanberra-gtk2)
- gst_all_1.gst-libav
- hackrf
- hpmyroom
- libao
- libcanberra (libcanberra_kde)
- libcanberra-gtk3
- libebur128
- libmikmod
- libofa
- libpulseaudio (libpulseaudio-vanilla)
- libsForQt5.knotifications (libsForQt515.knotifications ,plasma5Packages.knotifications)
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.phonon (libsForQt515.phonon ,plasma5Packages.phonon)
- libsForQt5.prison (libsForQt515.prison ,plasma5Packages.prison)
- libsForQt512.phonon
- libsForQt514.knotifications
- libsForQt514.kwallet
- libsForQt514.phonon
- libsForQt514.prison
- libshout
- miniaudicle
- nomachine-client
- openal (openalSoft)
- pcaudiolib
- pipewire_0_2
- pulsemixer
- youtube-dl (python38Packages.youtube-dl)
- qrencode
- rtaudio
- rubberband
- scrolls
- skypeforlinux
- smpeg
- smpeg2
- soapyaudio
- soapyhackrf
- sonic
- speex
- speexdsp
- upwork
- vcv-rack
- viber
- vorbis-tools
- xine-lib
- zita-convolver

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/science/chemistry/cp2k/default.nix:54:3:
```
   |
54 |   configurePhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/science/chemistry/cp2k/default.nix:81:3:
```
   |
81 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/chemistry/cp2k/default.nix:91:3:
```
   |
91 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

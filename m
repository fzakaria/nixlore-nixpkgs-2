From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Haunt update
Date: Fri, 06 Aug 2021 08:05:37 +0000
Message-ID: <132856.c894082926@nixpkgs.nixlore.dev>
In-Reply-To: <132856@nixpkgs.nixlore.dev>
References: <132856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132856#issuecomment-894082926
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132856` at eca0109b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  79 packages marked as broken and skipped:

- airtame
- ams-lv2
- artyFX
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
- processing
- pulseeffects-legacy
- python38Packages.caffe
- python38Packages.foxdot
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.caffe
- python39Packages.foxdot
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

  1 package failed to build:

- myserver <https://gist.github.com/7bfa316ee5c3929a63fc59e072a78f47>

  2532 packages skipped due to time constraints:

- CHOWTapeModel
- EmptyEpsilon
- MIDIVisualizer
- MMA
- SDL2_gfx
- SDL2_net
- SDL_Pango
- SDL_gfx
- SDL_gpu
- SDL_mixer
- ...

  38 packages built successfully:

- SDL
- SDL2
- SDL2_image
- SDL2_mixer
- SDL2_ttf
- SDL_image
- SDL_ttf
- autogen
- chromaprint
- ffmpeg (ffmpeg_4)
- fluidsynth
- gst_all_1.gst-libav
- guile (guile_2_2)
- guile-commonmark
- guile-lib
- guile-reader
- guile_1_8
- guile_3_0
- haunt
- libao
- libbs2b
- libcanberra-gtk3
- libjack2
- libmikmod
- libpulseaudio (libpulseaudio-vanilla)
- libsamplerate
- libsndfile
- lilv
- lv2
- openal (openalSoft)
- qrencode
- sbc
- scheme-bytestructures
- slibGuile
- smpeg
- smpeg2
- sratom
- twolame

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132856` at 730fdc4a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  49 packages marked as broken and skipped:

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
- unifi-video
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- vp
- xsw
- zgv

  1 package failed to build:

- myserver <https://gist.github.com/8c1d9459bf121e3103865645780283c2>

  3407 packages skipped due to time constraints:

- CHOWTapeModel
- DisnixWebService
- EmptyEpsilon
- MIDIVisualizer
- MMA
- SDL2_gfx
- SDL2_net
- SDL_Pango
- SDL_gfx
- SDL_gpu
- ...

  39 packages built successfully:

- SDL
- SDL2
- SDL2_image
- SDL2_mixer
- SDL2_ttf
- SDL_image
- SDL_ttf
- autogen
- chromaprint
- ffmpeg (ffmpeg_4)
- fluidsynth
- gst_all_1.gst-libav
- guile (guile_2_2)
- guile-commonmark
- guile-lib
- guile-reader
- guile_1_8
- guile_3_0
- haunt
- kakounePlugins.kakoune-rainbow
- libao
- libbs2b
- libcanberra-gtk3
- libjack2
- libmikmod
- libpulseaudio (libpulseaudio-vanilla)
- libsamplerate
- libsndfile
- lilv
- lv2
- openal (openalSoft)
- qrencode
- sbc
- scheme-bytestructures
- slibGuile
- smpeg
- smpeg2
- sratom
- twolame

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/guile/3.0.nix:45:5:
```
   |
45 |     buildInputs = [
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/guile/2.2.nix:46:5:
```
   |
46 |     buildInputs = [
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/guile/1.8.nix:45:3:
```
   |
45 |   buildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

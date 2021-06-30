From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: fix wrongly linking to Mesa on Darwin
Date: Wed, 30 Jun 2021 04:42:37 +0000
Message-ID: <128657.c871090895@nixpkgs.nixlore.dev>
In-Reply-To: <128657@nixpkgs.nixlore.dev>
References: <128657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128657#issuecomment-871090895
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128657` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  40 packages marked as broken and skipped:

- abuse
- beret
- ffmpeg_2
- ffmpeg_2_8
- freedroid
- gnuradio
- gnuradio3_7Minimal
- gnuradio3_8
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.osmosdr
- gnuradioMinimal
- gnuradioPackages.gnuradio
- hivelytracker
- holdingnuts
- idrisPackages.sdl
- impressive
- libav
- libav_0_8
- libav_11
- libav_12
- libretro.hatari
- libretro.picodrive
- libretro.scummvm
- libretro.stella
- littlegptracker
- monero-gui
- pcsxr
- pokerth
- pokerth-server
- pympress
- python38Packages.python-vlc
- python39Packages.python-vlc
- qemu_xen
- qemu_xen_4_10
- soundtracker
- torus-trooper
- tumiki-fighters
- uhexen2
- vp
- xsw

  16 packages failed to build:

- blender
- dgen-sdl
- gnuradio3_8Minimal
- gnuradio3_8Packages.gnuradio
- gnuradio3_8Packages.rds
- haskellPackages.SDL
- haskellPackages.SDL-gfx
- haskellPackages.SDL-image
- haskellPackages.SDL-mixer
- haskellPackages.SDL-mpeg
- haskellPackages.SDL-ttf
- jimtcl
- np2kai
- onscripter-en
- sfxr
- zaz

  26 packages built:

- SDL
- SDL_Pango
- SDL_gfx
- SDL_image
- SDL_mixer
- SDL_net
- SDL_sound
- SDL_ttf
- cheesecutter
- curseofwar-sdl
- dosbox
- frozen-bubble
- gargoyle
- goattracker
- goattracker-stereo
- hyperrogue
- mjpegtoolsFull
- mp3blaster
- perl530Packages.AlienSDL
- perl530Packages.SDL
- perl532Packages.AlienSDL
- perl532Packages.SDL
- schismtracker
- smpeg
- survex
- toppler

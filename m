From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack2: 1.9.17 -> 1.9.18
Date: Tue, 27 Apr 2021 05:18:34 +0000
Message-ID: <120810.c827319291@nixpkgs.nixlore.dev>
In-Reply-To: <120810@nixpkgs.nixlore.dev>
References: <120810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120810#issuecomment-827319291
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120810` at 8f9fff8e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  76 packages marked as broken and skipped:

- beret
- foo-yc20
- frogatto
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- ...

  1 package failed to build:

- renoise <https://gist.github.com/2d90d6f1ebf2ae5ade084d70053d571b>

  974 packages skipped due to time constraints:

- CHOWTapeModel
- MIDIVisualizer
- MMA
- Sylk
- _1oom
- _20kly
- a2jmidid
- abbaye-des-morts
- abuse
- adapta-gtk-theme
- ...

  23 packages built successfully:

- SDL2_mixer
- SDL_mixer
- alsaPluginWrapper
- alsaPlugins
- baudline
- castty
- fluidsynth
- fluidsynth_1
- gst_all_1.gst-plugins-good
- jack_capture
- jack_oscrolloscope
- jackmeter
- libjack2
- libsoundio
- pcaudiolib
- portaudio
- python38Packages.pyaudio
- python38Packages.rtmixer
- python38Packages.sounddevice
- rtaudio
- rtmidi
- zita-ajbridge
- zita-njbridge

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

From: "codyps" <codyps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vid-stab: 1.1.0 -> unstable-2022-05-30, fix linking against it with clang
Date: Wed, 24 Aug 2022 01:27:24 +0000
Message-ID: <188087.c1225063760@nixpkgs.nixlore.dev>
In-Reply-To: <188087@nixpkgs.nixlore.dev>
References: <188087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188087#issuecomment-1225063760
X-GitHub-Login: codyps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 188087` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.kdenlive
- libsForQt512.soundkonverter
- libsForQt514.kdenlive
- libsForQt514.soundkonverter

  6 packages failed to build:

- corrscope
- pixinsight
- python310Packages.dm-sonnet
- python310Packages.tensorflow-datasets
- python39Packages.dm-sonnet
- python39Packages.tensorflow-datasets

  50 packages built:

- MIDIVisualizer
- arcanPackages.all-wrapped
- arcanPackages.arcan
- arcanPackages.arcan-wrapped
- arcanPackages.durden-wrapped
- ffmpeg-full (arcanPackages.ffmpeg)
- arcanPackages.pipeworld-wrapped
- arcanPackages.prio-wrapped
- arcanPackages.xarcan
- ffmpeg_5-full
- handbrake
- haruna
- imagination
- jellyfin
- jellyfin-ffmpeg
- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- libsForQt5.mlt (libsForQt515.mlt ,plasma5Packages.mlt)
- soundkonverter (libsForQt5.soundkonverter)
- libsForQt512.mlt
- libsForQt514.mlt
- liquidsoap
- manim
- media-downloader
- megasync
- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-ndi
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.wlrobs
- olive-editor
- printrun
- python310Packages.moderngl-window
- python310Packages.pydub
- python310Packages.pyglet
- python310Packages.pytmx
- python39Packages.moderngl-window
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pytmx
- restream
- shotcut
- vid-stab
- webcamoid

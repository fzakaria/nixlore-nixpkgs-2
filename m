From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-sdk: 22.5.4 -> 22.6.5
Date: Tue, 24 Jan 2023 20:27:26 +0000
Message-ID: <199817.c1402595227@nixpkgs.nixlore.dev>
In-Reply-To: <199817@nixpkgs.nixlore.dev>
References: <199817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199817#issuecomment-1402595227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 199817` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- obs-studio-plugins.obs-hyperion

  3 packages failed to build:

- handbrake
- python310Packages.dm-sonnet
- python311Packages.pytmx

  48 packages built:

- MIDIVisualizer
- arcanPackages.all-wrapped
- arcanPackages.arcan
- arcanPackages.arcan-wrapped
- arcanPackages.cat9-wrapped
- arcanPackages.durden-wrapped
- ffmpeg-full (arcanPackages.ffmpeg)
- arcanPackages.pipeworld-wrapped
- arcanPackages.prio-wrapped
- arcanPackages.xarcan
- corrscope
- ffmpeg_5-full
- haruna
- imagination
- intel-media-sdk
- jellyfin
- jellyfin-ffmpeg
- libsForQt5.kdenlive (plasma5Packages.kdenlive)
- soundkonverter (libsForQt5.soundkonverter)
- liquidsoap
- manim
- media-downloader
- megasync
- obs-studio
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.wlrobs
- olive-editor
- printrun
- python310Packages.moderngl-window
- python310Packages.pydub
- python310Packages.pyglet
- python310Packages.pytmx
- python311Packages.moderngl-window
- python311Packages.pydub
- python311Packages.pyglet
- restream
- sunshine
- video-trimmer
- webcamoid

---

the 3 packages are already broken on master.

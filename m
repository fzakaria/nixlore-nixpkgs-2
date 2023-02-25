From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] ffmpeg-5: fix Vulkan builds
Date: Sat, 25 Feb 2023 17:37:47 +0000
Message-ID: <218281.c1445166098@nixpkgs.nixlore.dev>
In-Reply-To: <218281@nixpkgs.nixlore.dev>
References: <218281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218281#issuecomment-1445166098
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 218281` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- obs-studio-plugins.obs-hyperion

  4 packages failed to build:

- liquidsoap
- python310Packages.dm-sonnet
- python310Packages.tensorflow-datasets
- python311Packages.pytmx

  49 packages built:

- MIDIVisualizer
- arcanPackages.all-wrapped
- arcanPackages.arcan
- arcanPackages.arcan-wrapped
- arcanPackages.cat9-wrapped
- arcanPackages.durden-wrapped
- ffmpeg-full (arcanPackages.ffmpeg ,ffmpeg_4-full)
- arcanPackages.pipeworld-wrapped
- arcanPackages.prio-wrapped
- arcanPackages.xarcan
- corrscope
- ffmpeg_5-full
- handbrake
- haruna
- imagination
- jellyfin
- jellyfin-ffmpeg
- libsForQt5.kdenlive (plasma5Packages.kdenlive)
- soundkonverter (libsForQt5.soundkonverter)
- manim
- media-downloader
- megasync
- obs-studio
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-vaapi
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

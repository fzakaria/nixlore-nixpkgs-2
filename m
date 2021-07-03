From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmaf: 2.1.1 -> 2.2.0
Date: Sat, 03 Jul 2021 16:17:03 +0000
Message-ID: <129130.c873431694@nixpkgs.nixlore.dev>
In-Reply-To: <129130@nixpkgs.nixlore.dev>
References: <129130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129130#issuecomment-873431694
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129130` at c01bfaf2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.rl-coach <https://gist.github.com/dc69acdf8d8e50dd8a14fcaf55792a5a>

  5 packages skipped due to time constraints:

- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- libsForQt512.kdenlive
- libsForQt512.soundkonverter
- libsForQt514.kdenlive
- python38Packages.rl-coach

  27 packages built successfully:

- MIDIVisualizer
- ffmpeg-full
- handbrake
- imagination
- soundkonverter (libsForQt5.soundkonverter)
- libsForQt514.soundkonverter
- libvmaf
- liquidsoap
- manim
- olive-editor
- printrun
- python38Packages.baselines
- python38Packages.gym
- python38Packages.moderngl-window
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.pytmx
- python38Packages.roboschool
- python39Packages.baselines
- python39Packages.gym
- python39Packages.moderngl-window
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pytmx
- python39Packages.roboschool
- restream
- webcamoid

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

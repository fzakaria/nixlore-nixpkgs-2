From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 1.12.0 -> 2.0.0
Date: Fri, 04 Jun 2021 14:09:25 +0000
Message-ID: <125677.c854756811@nixpkgs.nixlore.dev>
In-Reply-To: <125677@nixpkgs.nixlore.dev>
References: <125677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125677#issuecomment-854756811
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125677` at 3277cf1b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python38Packages.spacy-transformers
- python38Packages.tensorflowWithCuda
- python39Packages.tensorflowWithCuda

  55 packages skipped due to time constraints:

- arrow-cpp
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.joystick
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- ...

  27 packages built successfully:

- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- flatbuffers (flatbuffers_2_0)
- flatbuffers_1_12
- gnome-keysign
- grab-site
- magic-wormhole (python38Packages.magic-wormhole)
- python38Packages.autobahn
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.daphne
- python38Packages.flatbuffers
- python38Packages.labgrid
- python38Packages.magic-wormhole-mailbox-server
- python39Packages.autobahn
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.daphne
- python39Packages.flatbuffers
- python39Packages.labgrid
- python39Packages.magic-wormhole
- python39Packages.magic-wormhole-mailbox-server
- vowpal-wabbit

--------

Result of `nixpkgs-review pr 125677` at 3277cf1b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  63 packages skipped due to time constraints:

- arrow-cpp
- gpt2tc
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.joystick
- ...

  27 packages built successfully:

- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- flatbuffers (flatbuffers_2_0)
- flatbuffers_1_12
- gnome-keysign
- grab-site
- magic-wormhole (python38Packages.magic-wormhole)
- python38Packages.autobahn
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.daphne
- python38Packages.flatbuffers
- python38Packages.labgrid
- python38Packages.magic-wormhole-mailbox-server
- python39Packages.autobahn
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.daphne
- python39Packages.flatbuffers
- python39Packages.labgrid
- python39Packages.magic-wormhole
- python39Packages.magic-wormhole-mailbox-server
- vowpal-wabbit

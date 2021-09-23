From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lib-}mediainfo: 21.03 -> 21.09
Date: Thu, 23 Sep 2021 17:23:41 +0000
Message-ID: <139192.c926010226@nixpkgs.nixlore.dev>
In-Reply-To: <139192@nixpkgs.nixlore.dev>
References: <139192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139192#issuecomment-926010226
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139192` at 912de509 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- filebot <https://gist.github.com/3a200e2e0b4d72f4ae23d081315747ff>

  11 packages built successfully:

- libmediainfo
- lidarr
- mediaelch
- mediainfo
- mediainfo-gui
- mirage-im
- python38Packages.pymediainfo
- python39Packages.pymediainfo
- radarr
- rapid-photo-downloader
- sonarr

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139192` at 912de509 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- filebot <https://gist.github.com/041770b85c00a532994c7ac96c75f128>
- ultrastar-manager <https://gist.github.com/d1c95e33bf7d1d60b01dbab80640a2b3>

  14 packages built successfully:

- libmediainfo
- lidarr
- mediaelch
- mediainfo
- mediainfo-gui
- megacmd
- megasync
- mirage-im
- python38Packages.pymediainfo
- python39Packages.pymediainfo
- radarr
- rapid-photo-downloader
- sonarr
- ums

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

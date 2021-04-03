From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmediainfo: 20.09 -> 21.03
Date: Sat, 03 Apr 2021 19:50:22 +0000
Message-ID: <118425.c812917186@nixpkgs.nixlore.dev>
In-Reply-To: <118425@nixpkgs.nixlore.dev>
References: <118425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118425#issuecomment-812917186
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118425` at bfeba88b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- filebot <https://gist.github.com/c7c4339698704fa57b1026a78fa93879>
- ultrastar-manager <https://gist.github.com/5d100064d29898b79bbebdb0c9b7b791>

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
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118425` at bfeba88b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- filebot <https://gist.github.com/e03e4ffaf5027186e49ce43c554f5ede>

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
Please exercise your independent judgement.

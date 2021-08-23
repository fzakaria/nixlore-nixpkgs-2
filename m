From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: split dev output
Date: Mon, 23 Aug 2021 04:46:34 +0000
Message-ID: <135340.c903439340@nixpkgs.nixlore.dev>
In-Reply-To: <135340@nixpkgs.nixlore.dev>
References: <135340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135340#issuecomment-903439340
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135340` at 145b75fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sublime-music <https://gist.github.com/0a7a367b62851ca8382d78c4b425ad07>

  1 package skipped due to time constraints:

- plex-mpv-shim

  16 packages built successfully:

- anki
- ankisyncd
- celluloid
- curseradio
- hydrus
- jellyfin-mpv-shim
- jftui
- minitube
- mnemosyne
- mpc-qt
- mpv-unwrapped
- mpvScripts.mpris
- python38Packages.mpv
- python39Packages.mpv
- qimgv
- somafm-cli

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135340` at 145b75fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- plex-media-player
- plex-mpv-shim

  21 packages built successfully:

- anki
- ankisyncd
- celluloid
- curseradio
- haruna
- hydrus
- jellyfin-media-player
- jellyfin-mpv-shim
- jftui
- minitube
- mnemosyne
- mpc-qt
- mpv
- mpv-unwrapped
- mpvScripts.mpris
- python38Packages.mpv
- python39Packages.mpv
- qimgv
- somafm-cli
- sublime-music
- ytfzf

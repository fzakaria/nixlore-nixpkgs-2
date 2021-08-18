From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker-miners: 3.1.1 -> 3.2.0.alpha.1
Date: Wed, 18 Aug 2021 11:35:11 +0000
Message-ID: <134540.c901040179@nixpkgs.nixlore.dev>
In-Reply-To: <134540@nixpkgs.nixlore.dev>
References: <134540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134540#issuecomment-901040179
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134540` at daa0462a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/264562cabd27f729f89e2f0b7b00d1bf>

  14 packages built successfully:

- dropbox-cli
- gnome-photos (gnome.gnome-photos)
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- tracker-miners (gnome.tracker-miners)
- kgx
- pantheon.extra-elementary-contracts
- phosh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134540` at daa0462a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/c713374a779beb6f7bf82d03add6dd0c>

  13 packages built successfully:

- gnome-photos (gnome.gnome-photos)
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- tracker-miners (gnome.tracker-miners)
- kgx
- pantheon.extra-elementary-contracts
- phosh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

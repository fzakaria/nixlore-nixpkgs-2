From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgrss: pname + version
Date: Fri, 06 Aug 2021 09:11:51 +0000
Message-ID: <132868.c894122749@nixpkgs.nixlore.dev>
In-Reply-To: <132868@nixpkgs.nixlore.dev>
References: <132868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132868#issuecomment-894122749
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132868` at b924d35a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/121cdb659109517374f0b9b8ad2784b4>

  15 packages built successfully:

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
- libgrss
- pantheon.extra-elementary-contracts
- phosh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132868` at b924d35a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/4f94ebf9807658665076b9481da876d1>

  14 packages built successfully:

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
- libgrss
- pantheon.extra-elementary-contracts
- phosh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.exdown: 0.8.5 -> 0.8.6
Date: Mon, 05 Apr 2021 04:32:40 +0000
Message-ID: <118543.c813175636@nixpkgs.nixlore.dev>
In-Reply-To: <118543@nixpkgs.nixlore.dev>
References: <118543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118543#issuecomment-813175636
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118543` at 1f160a01 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built successfully:

- python38Packages.accupy
- python38Packages.dufte
- python38Packages.exdown
- python38Packages.meshio
- python38Packages.perfplot
- python38Packages.pyfma
- python38Packages.sfepy
- python38Packages.termplotlib
- python39Packages.accupy
- python39Packages.dufte
- python39Packages.exdown
- python39Packages.meshio
- python39Packages.perfplot
- python39Packages.pyfma
- python39Packages.sfepy
- python39Packages.termplotlib

--------

Result of `nixpkgs-review pr 118543` at 1f160a01 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.meshio <https://gist.github.com/7ac80efa507b2403954df0e96f3794de>
- python38Packages.sfepy <https://gist.github.com/5fd1f4eb068f8a7dd12509d79ecd0e55>
- python39Packages.meshio <https://gist.github.com/b1b48897856c4dac9dd2a2f76b8d179f>
- python39Packages.sfepy <https://gist.github.com/107904427f3ccd0c4560373f39504afd>

  12 packages built successfully:

- python38Packages.accupy
- python38Packages.dufte
- python38Packages.exdown
- python38Packages.perfplot
- python38Packages.pyfma
- python38Packages.termplotlib
- python39Packages.accupy
- python39Packages.dufte
- python39Packages.exdown
- python39Packages.perfplot
- python39Packages.pyfma
- python39Packages.termplotlib

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

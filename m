From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmidi: 217 -> 234
Date: Wed, 11 Aug 2021 16:28:48 +0000
Message-ID: <133485.c896971991@nixpkgs.nixlore.dev>
In-Reply-To: <133485@nixpkgs.nixlore.dev>
References: <133485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133485#issuecomment-896971991
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133485` at e9597a06 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- impressive

  3 packages failed to build:

- purePackages.midi <https://gist.github.com/897644f97a3533abf1f0f6e47905ce50>
- python38Packages.rl-coach <https://gist.github.com/10e8ede7175a474a1a6aa7b705f436c6>
- python39Packages.rl-coach <https://gist.github.com/14bf1ffe02b5384a2b94527aed72689b>

  1 package skipped due to time constraints:

- musescore

  21 packages built successfully:

- _20kly
- cantoolz
- denemo
- endgame-singularity
- frescobaldi
- gnome.aisleriot
- lenmus
- mixxx
- orca-c
- portmidi
- pysolfc
- python38Packages.mido
- python38Packages.pygame
- python38Packages.pygame-gui
- python38Packages.pytmx
- python39Packages.mido
- python39Packages.pygame
- python39Packages.pygame-gui
- python39Packages.pytmx
- video2midi
- xjadeo

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133485` at 677f1be5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- impressive

  4 packages failed to build:

- lenmus <https://gist.github.com/96944bbbe4ca3392b0348ce2969acd52>
- purePackages.midi <https://gist.github.com/495657233f06f642f6df99aff03adcdc>
- python38Packages.rl-coach <https://gist.github.com/39f9d1a438280acdaa4a8ceb21e845c7>
- python39Packages.rl-coach <https://gist.github.com/81368acd6181ce425295aeaef5396a86>

  2 packages skipped due to time constraints:

- mixxx
- musescore

  20 packages built successfully:

- _20kly
- brutalmaze
- cantoolz
- denemo
- endgame-singularity
- frescobaldi
- gnome.aisleriot
- orca-c
- portmidi
- pysolfc
- python38Packages.mido
- python38Packages.pygame
- python38Packages.pygame-gui
- python38Packages.pytmx
- python39Packages.mido
- python39Packages.pygame
- python39Packages.pygame-gui
- python39Packages.pytmx
- video2midi
- xjadeo

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

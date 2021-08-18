From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.ftfy: 5.9 -> 6.0.3
Date: Wed, 18 Aug 2021 20:14:25 +0000
Message-ID: <134659.c901400363@nixpkgs.nixlore.dev>
In-Reply-To: <134659@nixpkgs.nixlore.dev>
References: <134659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134659#issuecomment-901400363
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134659` at 057b31cf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.scancode-toolkit <https://gist.github.com/99d82d5315cedaa6919a6fa5b3a538f9>
- python39Packages.scancode-toolkit <https://gist.github.com/4864a67f51229bacd48604df57cebe03>

  4 packages built successfully:

- python38Packages.ftfy
- python38Packages.wordfreq
- python39Packages.ftfy
- python39Packages.wordfreq

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134659` at 057b31cf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.scancode-toolkit <https://gist.github.com/97bbcbce6b348a08c95fe8616398db52>
- python39Packages.scancode-toolkit <https://gist.github.com/cbd2c19f76ff0368a03ef59e9ce23175>

  4 packages built successfully:

- python38Packages.ftfy
- python38Packages.wordfreq
- python39Packages.ftfy
- python39Packages.wordfreq

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

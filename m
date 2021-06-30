From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.drumstick: 2.2.1 -> 2.3.0
Date: Wed, 30 Jun 2021 21:25:24 +0000
Message-ID: <128769.c871738460@nixpkgs.nixlore.dev>
In-Reply-To: <128769@nixpkgs.nixlore.dev>
References: <128769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128769#issuecomment-871738460
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128769` at 6f03c528 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.minuet <https://gist.github.com/f03573f23d5356111cccb83964a50001>

  7 packages built successfully:

- kmetronome
- libsForQt5.drumstick (libsForQt515.drumstick ,plasma5Packages.drumstick)
- libsForQt5.minuet (libsForQt515.minuet ,plasma5Packages.minuet)
- libsForQt512.drumstick
- libsForQt514.drumstick
- libsForQt514.minuet
- vmpk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128769` at 6f03c528 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.minuet <https://gist.github.com/69950d329281eec24e7f7de4394f04cd>

  7 packages built successfully:

- kmetronome
- libsForQt5.drumstick (libsForQt515.drumstick ,plasma5Packages.drumstick)
- libsForQt5.minuet (libsForQt515.minuet ,plasma5Packages.minuet)
- libsForQt512.drumstick
- libsForQt514.drumstick
- libsForQt514.minuet
- vmpk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

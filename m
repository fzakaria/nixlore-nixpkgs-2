From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.perfplot: 0.9.5 -> 0.9.6
Date: Sun, 01 Aug 2021 09:48:37 +0000
Message-ID: <132291.c890486623@nixpkgs.nixlore.dev>
In-Reply-To: <132291@nixpkgs.nixlore.dev>
References: <132291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132291#issuecomment-890486623
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132291` at 5b683507 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.accupy <https://gist.github.com/0964d9ec598efcf2561b4a93f335fec9>
- python39Packages.accupy <https://gist.github.com/460b2b0a0f23fdf2dc6ceb2a62f1f86a>

  4 packages built successfully:

- python38Packages.dufte
- python38Packages.perfplot
- python39Packages.dufte
- python39Packages.perfplot

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132291` at abdd33ed run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- python38Packages.accupy
- python38Packages.dufte
- python38Packages.perfplot
- python38Packages.pyfma
- python39Packages.accupy
- python39Packages.dufte
- python39Packages.perfplot
- python39Packages.pyfma

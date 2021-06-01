From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.9.3 -> 0.9.4
Date: Tue, 01 Jun 2021 14:07:36 +0000
Message-ID: <125203.c852155297@nixpkgs.nixlore.dev>
In-Reply-To: <125203@nixpkgs.nixlore.dev>
References: <125203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125203#issuecomment-852155297
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125203` at a0d900b8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python39Packages.cozy <https://gist.github.com/a9a41bc99bc0e6dc980b12463e99ebc6>
- python39Packages.kmapper <https://gist.github.com/74fac20fe5d6b0c6a9b126b9125995aa>
- python39Packages.python-igraph <https://gist.github.com/efeed621a9c7f59bd4b814f4e1d44620>

  2 packages skipped due to time constraints:

- hal-hardware-analyzer
- python38Packages.scikit-tda

  4 packages built successfully:

- igraph
- python38Packages.cozy
- python38Packages.kmapper
- python38Packages.python-igraph

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

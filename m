From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kmapper: fix tests
Date: Fri, 07 May 2021 20:02:43 +0000
Message-ID: <122088.c834739708@nixpkgs.nixlore.dev>
In-Reply-To: <122088@nixpkgs.nixlore.dev>
References: <122088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122088#issuecomment-834739708
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122088` at 342a8db2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.kmapper
- python38Packages.scikit-tda
- python39Packages.kmapper

--------

Result of `nixpkgs-review pr 122088` at 342a8db2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.kmapper <https://gist.github.com/d11312d6839ecbb52c4c7ce883600a4a>

  1 package skipped due to time constraints:

- python38Packages.scikit-tda

  1 package built successfully:

- python38Packages.kmapper

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

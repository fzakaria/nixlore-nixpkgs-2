From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datasets: 1.4.1 -> 1.8.0
Date: Sat, 03 Jul 2021 11:03:38 +0000
Message-ID: <129091.c873390217@nixpkgs.nixlore.dev>
In-Reply-To: <129091@nixpkgs.nixlore.dev>
References: <129091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129091#issuecomment-873390217
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129091` at f15ba165 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python38Packages.spacy-transformers

  6 packages built successfully:

- python38Packages.datasets
- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.datasets
- python39Packages.tokenizers
- python39Packages.transformers

--------

Result of `nixpkgs-review pr 129091` at f15ba165 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.spacy-transformers <https://gist.github.com/990eb0aa682b651ca832ce73452a0f2f>

  6 packages built successfully:

- python38Packages.datasets
- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.datasets
- python39Packages.tokenizers
- python39Packages.transformers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.10.3 -> unstable-2021-08-13
Date: Wed, 25 Aug 2021 16:03:01 +0000
Message-ID: <135659.c905658498@nixpkgs.nixlore.dev>
In-Reply-To: <135659@nixpkgs.nixlore.dev>
References: <135659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135659#issuecomment-905658498
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135659` at 9bb73fdd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.spacy-transformers
- python39Packages.spacy-transformers

  4 packages built successfully:

- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.tokenizers
- python39Packages.transformers

--------

Result of `nixpkgs-review pr 135659` at 3194cede run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.spacy-transformers <https://gist.github.com/c465f17490a89cbd89d108dbf0524e7d>

  1 package skipped due to time constraints:

- python39Packages.spacy-transformers

  4 packages built successfully:

- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.tokenizers
- python39Packages.transformers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

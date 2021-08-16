From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-cloud-kms: 2.3.0 -> 2.5.0
Date: Mon, 16 Aug 2021 09:05:02 +0000
Message-ID: <134156.c899348807@nixpkgs.nixlore.dev>
In-Reply-To: <134156@nixpkgs.nixlore.dev>
References: <134156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134156#issuecomment-899348807
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134156` at a3af5a4f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  2 packages failed to build:

- python38Packages.pathy <https://gist.github.com/d08d338141e1e9d6f2932be074559245>
- python39Packages.pathy <https://gist.github.com/1fbb71fe18b5e9ff7348e0bf9fc23f1e>

  14 packages built successfully:

- dvc-with-remotes
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-storage
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-kms
- python39Packages.google-cloud-storage
- python39Packages.smart-open
- snakemake

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-crc32c: 1.1.3 -> 1.2.0
Date: Wed, 22 Sep 2021 05:45:50 +0000
Message-ID: <138889.c924605215@nixpkgs.nixlore.dev>
In-Reply-To: <138889@nixpkgs.nixlore.dev>
References: <138889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138889#issuecomment-924605215
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138889` at 69a7a1e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.spacy <https://gist.github.com/0e75fa0fc735b38c1d381b2f44284175>
- python38Packages.spacy-transformers <https://gist.github.com/1a5d80fffca14be513873e3e15b5f2ac>
- python38Packages.textacy <https://gist.github.com/4673dc219f7e543cc36e2b222ae7a10d>
- python39Packages.spacy <https://gist.github.com/441f7e480d260af5c5fa4d65a3384102>
- python39Packages.spacy-transformers <https://gist.github.com/9a8bf0eb597f21634d3e48bfdb7d8bbe>
- python39Packages.textacy <https://gist.github.com/3680d917ef178151a9dc29512e384426>

  18 packages built successfully:

- dvc-with-remotes
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-storage
- python38Packages.google-crc32c
- python38Packages.google-resumable-media
- python38Packages.pathy
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-storage
- python39Packages.google-crc32c
- python39Packages.google-resumable-media
- python39Packages.pathy
- python39Packages.smart-open
- snakemake

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138889` at 69a7a1e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  18 packages built successfully:

- dvc-with-remotes
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-storage
- python38Packages.google-crc32c
- python38Packages.google-resumable-media
- python38Packages.pathy
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-storage
- python39Packages.google-crc32c
- python39Packages.google-resumable-media
- python39Packages.pathy
- python39Packages.smart-open
- snakemake

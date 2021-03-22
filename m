From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colorlog: 4.7.2 -> 4.8.0
Date: Mon, 22 Mar 2021 13:48:36 +0000
Message-ID: <117226.c804075357@nixpkgs.nixlore.dev>
In-Reply-To: <117226@nixpkgs.nixlore.dev>
References: <117226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117226#issuecomment-804075357
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117226` at 4e51f855 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.optuna
- python39Packages.optuna

  2 packages failed to build:

- apache-airflow <https://gist.github.com/6b7480c41cfc0feddcaf7eee8271b0a6>
- rapid-photo-downloader <https://gist.github.com/a9088f352db1fcd1b400d45e34250326>

  1 package skipped due to time constraints:

- tts

  17 packages built successfully:

- cot (python38Packages.cot)
- errbot
- python38Packages.abodepy
- python38Packages.clldutils
- python38Packages.colorlog
- python38Packages.dask-gateway-server
- python38Packages.phonemizer
- python38Packages.segments
- python38Packages.skybellpy
- python39Packages.abodepy
- python39Packages.clldutils
- python39Packages.colorlog
- python39Packages.cot
- python39Packages.dask-gateway-server
- python39Packages.phonemizer
- python39Packages.segments
- python39Packages.skybellpy

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117226` at 4e51f855 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.optuna
- python39Packages.optuna

  2 packages failed to build:

- apache-airflow <https://gist.github.com/c4ea8099f5ffd8598c7263a7b214713c>
- rapid-photo-downloader <https://gist.github.com/7e75546f9880cdd4a69a0b7258f700a4>

  1 package skipped due to time constraints:

- tts

  18 packages built successfully:

- cot (python38Packages.cot)
- errbot
- esphome
- python38Packages.abodepy
- python38Packages.clldutils
- python38Packages.colorlog
- python38Packages.dask-gateway-server
- python38Packages.phonemizer
- python38Packages.segments
- python38Packages.skybellpy
- python39Packages.abodepy
- python39Packages.clldutils
- python39Packages.colorlog
- python39Packages.cot
- python39Packages.dask-gateway-server
- python39Packages.phonemizer
- python39Packages.segments
- python39Packages.skybellpy

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

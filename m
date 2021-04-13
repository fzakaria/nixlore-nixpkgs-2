From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colorlog: 4.8.0 -> 5.0.1
Date: Tue, 13 Apr 2021 16:25:50 +0000
Message-ID: <119344.c818870591@nixpkgs.nixlore.dev>
In-Reply-To: <119344@nixpkgs.nixlore.dev>
References: <119344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119344#issuecomment-818870591
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119344` at f4092dd6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.optuna
- python39Packages.optuna

  3 packages failed to build:

- apache-airflow <https://gist.github.com/369691805b0ac73a6b0f35e3069fa51e>
- cot <https://gist.github.com/2660def7ce8057d81febb4b46f4ff4ff> (python38Packages.cot)
- python39Packages.cot <https://gist.github.com/b1a432878d956b79c2dfe4c548d2f9a9>

  1 package skipped due to time constraints:

- tts

  18 packages built successfully:

- errbot
- python38Packages.abodepy
- python38Packages.clldutils
- python38Packages.colorlog
- python38Packages.dask-gateway-server
- python38Packages.phonemizer
- python38Packages.pyenvisalink
- python38Packages.segments
- python38Packages.skybellpy
- python39Packages.abodepy
- python39Packages.clldutils
- python39Packages.colorlog
- python39Packages.dask-gateway-server
- python39Packages.phonemizer
- python39Packages.pyenvisalink
- python39Packages.segments
- python39Packages.skybellpy
- rapid-photo-downloader

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119344` at f4092dd6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.optuna
- python39Packages.optuna

  3 packages failed to build:

- apache-airflow <https://gist.github.com/4405ce3b9133a03a2b17fe76373f423e>
- cot <https://gist.github.com/e2567327bb9fdb4899cd4b7ccb33c2a7> (python38Packages.cot)
- python39Packages.cot <https://gist.github.com/ed940ca9bae2c1267048c72c052350ca>

  1 package skipped due to time constraints:

- tts

  19 packages built successfully:

- errbot
- esphome
- python38Packages.abodepy
- python38Packages.clldutils
- python38Packages.colorlog
- python38Packages.dask-gateway-server
- python38Packages.phonemizer
- python38Packages.pyenvisalink
- python38Packages.segments
- python38Packages.skybellpy
- python39Packages.abodepy
- python39Packages.clldutils
- python39Packages.colorlog
- python39Packages.dask-gateway-server
- python39Packages.phonemizer
- python39Packages.pyenvisalink
- python39Packages.segments
- python39Packages.skybellpy
- rapid-photo-downloader

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

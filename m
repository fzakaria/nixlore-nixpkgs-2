From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rich: 10.4.0 -> 10.7.0
Date: Tue, 10 Aug 2021 21:02:31 +0000
Message-ID: <133308.c896314347@nixpkgs.nixlore.dev>
In-Reply-To: <133308@nixpkgs.nixlore.dev>
References: <133308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133308#issuecomment-896314347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 133308` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

14 packages marked as broken and skipped:

- python38Packages.optuna
- python38Packages.pymatgen-lammps
- python38Packages.pymc3
- python38Packages.pywick
- python38Packages.shap
- python38Packages.skorch
- python38Packages.tvdb_api
- python39Packages.optuna
- python39Packages.pymatgen-lammps
- python39Packages.pymc3
- python39Packages.pywick
- python39Packages.shap
- python39Packages.skorch
- python39Packages.tvdb_api

  31 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- checkov: log was empty
- python38Packages.apache-airflow: log was empty
- python38Packages.censys: log was empty
- python38Packages.gradient: log was empty
- python38Packages.gradient-utils: log was empty
- python38Packages.pytorch-metric-learning: log was empty
- python38Packages.scancode-toolkit: log was empty
- python38Packages.spacy: log was empty
- python38Packages.spacy-transformers: log was empty
- python38Packages.sunpy: log was empty
- python38Packages.textacy: log was empty
- python38Packages.toggl-cli: log was empty
- python38Packages.tokenizers: log was empty
- python38Packages.transformers: log was empty
- python39Packages.apache-airflow: log was empty
- python39Packages.censys: log was empty
- python39Packages.datashader: log was empty
- python39Packages.gradient: log was empty
- python39Packages.gradient-utils: log was empty
- python39Packages.pytorch-metric-learning: log was empty
- python39Packages.scancode-toolkit: log was empty
- python39Packages.spacy: log was empty
- python39Packages.spacy-transformers: log was empty
- python39Packages.sunpy: log was empty
- python39Packages.textacy: log was empty
- python39Packages.toggl-cli: log was empty
- python39Packages.tokenizers: log was empty
- python39Packages.transformers: log was empty
- theharvester: log was empty
- tts: log was empty

  1 package failed to build and are new build failure:

- home-assistant: log was empty

200 packages built:

- aiodnsbrute
- ansible-lint (python39Packages.ansible-lint)
- apio
- backblaze-b2
- calibre-web
- check_systemd
- conan
- cryptop
- deja-dup
- dpt-rp1-py
- duplicity
- duply
- evdevremapkeys
- evillimiter
- ffmpeg-normalize
- gdown (python39Packages.gdown)
- gnome-keysign
- jellyfin-mpv-shim
- kaggle (python39Packages.kaggle)
- keepkey_agent (python39Packages.keepkey_agent)
- ldeep
- ledger_agent (python39Packages.ledger_agent)
- lieer
- luigi
- magic-wormhole (python39Packages.magic-wormhole)
- manim
- mathlibtools (python39Packages.mathlibtools)
- mnamer
- mnemosyne
- noto-fonts-emoji
- ocrmypdf
- papis (python39Packages.papis)
- past-time
- pferd
- piston-cli
- plex-mpv-shim
- python38Packages.afdko
- python38Packages.aiosmb
- python38Packages.angrop
- python38Packages.ansible-kernel
- python38Packages.ansible-lint
- python38Packages.ansible-runner
- python38Packages.b2sdk
- python38Packages.baselines
- python38Packages.castepxbin
- python38Packages.cirq
- python38Packages.cirq-core
- python38Packages.cirq-google
- python38Packages.cve-bin-tool
- python38Packages.datasets
- python38Packages.datashader
- python38Packages.dipy
- python38Packages.dnachisel
- python38Packages.enrich
- python38Packages.ffmpeg-progress-yield
- python38Packages.gdown
- python38Packages.genome-collector
- python38Packages.graphtage
- python38Packages.gtts
- python38Packages.habanero
- python38Packages.holoviews
- python38Packages.huggingface-hub
- python38Packages.hvplot
- python38Packages.hyperopt
- python38Packages.ignite
- python38Packages.intake
- python38Packages.internetarchive
- python38Packages.kaggle
- python38Packages.keepkey_agent
- python38Packages.ledger_agent
- python38Packages.libagent
- python38Packages.lsassy
- python38Packages.magic-wormhole
- python38Packages.mathlibtools
- python38Packages.mesa
- python38Packages.monty
- python38Packages.moviepy
- python38Packages.msldap
- python38Packages.myfitnesspal
- python38Packages.nagiosplugin
- python38Packages.nbsmoke
- python38Packages.ndjson
- python38Packages.nltk
- python38Packages.nototools
- python38Packages.opensimplex
- python38Packages.panel
- python38Packages.papermill
- python38Packages.papis
- python38Packages.parfive
- python38Packages.perfplot
- python38Packages.pipdate
- python38Packages.plexapi
- python38Packages.proglog
- python38Packages.pymatgen
- python38Packages.pypdf3
- python38Packages.pypiserver
- python38Packages.pyppeteer
- python38Packages.pypykatz
- python38Packages.pyro-ppl
- python38Packages.pysychonaut
- python38Packages.python-daemon
- python38Packages.python-miio
- python38Packages.python-mpv-jsonipc
- python38Packages.pytorch-lightning
- python38Packages.rbtools
- python38Packages.requests-cache
- python38Packages.rich
- python38Packages.rising
- python38Packages.sacremoses
- python38Packages.salmon-mail
- python38Packages.sumo
- python38Packages.surepy
- python38Packages.thinc
- python38Packages.tqdm
- python38Packages.trezor_agent
- python38Packages.tubeup
- python38Packages.twine
- python39Packages.afdko
- python39Packages.aiosmb
- python39Packages.angrop
- python39Packages.ansible-kernel
- python39Packages.ansible-runner
- python39Packages.b2sdk
- python39Packages.baselines
- python39Packages.castepxbin
- python39Packages.cirq
- python39Packages.cirq-core
- python39Packages.cirq-google
- python39Packages.cve-bin-tool
- python39Packages.datasets
- python39Packages.dipy
- python39Packages.dnachisel
- python39Packages.enrich
- python39Packages.ffmpeg-progress-yield
- python39Packages.genome-collector
- python39Packages.graphtage
- python39Packages.gtts
- python39Packages.habanero
- python39Packages.holoviews
- python39Packages.huggingface-hub
- python39Packages.hvplot
- python39Packages.hyperopt
- python39Packages.ignite
- python39Packages.intake
- python39Packages.internetarchive
- python39Packages.libagent
- python39Packages.lsassy
- python39Packages.mesa
- python39Packages.monty
- python39Packages.moviepy
- python39Packages.msldap
- python39Packages.myfitnesspal
- python39Packages.nagiosplugin
- python39Packages.nbsmoke
- python39Packages.ndjson
- python39Packages.nltk
- python39Packages.nototools
- python39Packages.opensimplex
- python39Packages.panel
- python39Packages.papermill
- python39Packages.parfive
- python39Packages.perfplot
- python39Packages.pipdate
- python39Packages.plexapi
- python39Packages.proglog
- python39Packages.pymatgen
- python39Packages.pypdf3
- python39Packages.pypiserver
- python39Packages.pyppeteer
- python39Packages.pypykatz
- python39Packages.pyro-ppl
- python39Packages.pysychonaut
- python39Packages.python-daemon
- python39Packages.python-miio
- python39Packages.python-mpv-jsonipc
- python39Packages.pytorch-lightning
- python39Packages.rbtools
- python39Packages.requests-cache
- python39Packages.rich
- python39Packages.rising
- python39Packages.sacremoses
- python39Packages.salmon-mail
- python39Packages.sumo
- python39Packages.surepy
- python39Packages.thinc
- python39Packages.tqdm
- trezor_agent (python39Packages.trezor_agent)
- python39Packages.tubeup
- twine (python39Packages.twine)
- r128gain
- sacad
- spotdl
- tahoe-lafs
- tartube
- tinyprog
- tockloader
- twitter-color-emoji
- urlwatch
- wlc
- ytmdl

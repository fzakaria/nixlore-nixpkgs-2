From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.GitPython: 3.1.24 -> 3.1.25
Date: Tue, 11 Jan 2022 13:43:12 +0000
Message-ID: <153898.c1009976999@nixpkgs.nixlore.dev>
In-Reply-To: <153898@nixpkgs.nixlore.dev>
References: <153898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153898#issuecomment-1009976999
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 153898` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- cq-editor
- invoice2data
- mlflow-server
- python38Packages.mlflow
- python38Packages.pyls-black
- python38Packages.pyls-mypy
- python38Packages.python-language-server
- python38Packages.rabbitpy
- python38Packages.spyder
- python39Packages.mlflow
- python39Packages.rabbitpy

  1 package blacklisted:

- tests.nixos-functions.nixosTest-test

  39 packages failed to build:

- apache-airflow (python39Packages.apache-airflow)
- archivebox
- aws-sam-cli
- awslimitchecker
- conan
- home-assistant
- paperless-ng
- prospector
- python38Packages.aio-georss-client
- python38Packages.aio-georss-gdacs
- python38Packages.apache-airflow
- python38Packages.dateparser
- python38Packages.flask-common
- python38Packages.georss-client
- python38Packages.georss-generic-client
- python38Packages.georss-ign-sismologia-client
- python38Packages.georss-ingv-centro-nazionale-terremoti-client
- python38Packages.georss-nrcan-earthquakes-client
- python38Packages.georss-qld-bushfire-alert-client
- python38Packages.georss-tfs-incidents-client
- python38Packages.georss-wa-dfes-client
- python38Packages.gruut
- python38Packages.jupyterlab-git
- python38Packages.jupytext
- python38Packages.maya
- python38Packages.nbdime
- python38Packages.parsedmarc
- python38Packages.phik
- python38Packages.pylint-django
- python38Packages.python-binance
- python38Packages.renault-api
- python38Packages.secure
- python38Packages.stytra
- python38Packages.versionfinder
- python39Packages.jupyterlab-git
- python39Packages.jupytext
- python39Packages.pylint-django
- python39Packages.versionfinder
- tts

  124 packages built:

- agda-pkg
- apksigcopier
- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- buku
- checkov
- cmake-format
- csvs-to-sqlite
- dvc
- dvc-with-remotes
- fdroidserver
- flitter
- freecad
- git-annex-remote-googledrive
- git-privacy
- git-repo-updater
- git-up
- gruut (python39Packages.gruut)
- home-assistant-cli
- legit
- mathlibtools (python39Packages.mathlibtools)
- opentimestamps-client
- portmod
- python38Packages.GitPython
- python38Packages.aioamqp
- python38Packages.angr
- python38Packages.angrcli
- python38Packages.angrop
- python38Packages.bandit
- python38Packages.buildbot
- python38Packages.buildbot-full
- python38Packages.buildbot-ui
- python38Packages.cccolutils
- python38Packages.diff-cover
- python38Packages.dragonfly
- python38Packages.git-sweep
- python38Packages.mathlibtools
- python38Packages.opentimestamps
- python38Packages.pamqp
- python38Packages.py-desmume
- python38Packages.pylint
- python38Packages.pylint-celery
- python38Packages.pylint-flask
- python38Packages.pylint-plugin-utils
- python38Packages.pyls-flake8
- python38Packages.pyls-isort
- python38Packages.pyls-spyder
- python38Packages.pylsp-mypy
- python38Packages.pynput
- python38Packages.pytest-pylint
- python38Packages.python-lsp-black
- python38Packages.python-lsp-server
- python38Packages.pytile
- python38Packages.setuptools-lint
- python38Packages.skytemple-dtef
- python38Packages.skytemple-files
- python38Packages.skytemple-ssb-debugger
- python38Packages.tern
- python38Packages.tilequant
- python39Packages.GitPython
- python39Packages.aio-georss-client
- python39Packages.aio-georss-gdacs
- python39Packages.aioamqp
- python39Packages.angr
- python39Packages.angrcli
- python39Packages.angrop
- python39Packages.bandit
- python39Packages.cccolutils
- python39Packages.dateparser
- python39Packages.diff-cover
- python39Packages.dragonfly
- python39Packages.flask-common
- python39Packages.georss-client
- python39Packages.georss-generic-client
- python39Packages.georss-ign-sismologia-client
- python39Packages.georss-ingv-centro-nazionale-terremoti-client
- python39Packages.georss-nrcan-earthquakes-client
- python39Packages.georss-qld-bushfire-alert-client
- python39Packages.georss-tfs-incidents-client
- python39Packages.georss-wa-dfes-client
- python39Packages.git-sweep
- python39Packages.maya
- python39Packages.nbdime
- python39Packages.opentimestamps
- python39Packages.pamqp
- python39Packages.parsedmarc
- python39Packages.phik
- python39Packages.py-desmume
- python39Packages.pylint
- python39Packages.pylint-celery
- python39Packages.pylint-flask
- python39Packages.pylint-plugin-utils
- python39Packages.pyls-flake8
- python39Packages.pyls-isort
- python39Packages.pyls-spyder
- python39Packages.pylsp-mypy
- python39Packages.pynput
- python39Packages.pytest-pylint
- python39Packages.python-binance
- python39Packages.python-lsp-black
- python39Packages.python-lsp-server
- python39Packages.pytile
- python39Packages.renault-api
- python39Packages.secure
- python39Packages.setuptools-lint
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files
- python39Packages.skytemple-ssb-debugger
- python39Packages.stytra
- python39Packages.tern
- python39Packages.tilequant
- remarkable-mouse
- skytemple
- snakemake
- sqlfluff
- streamlit
- terraform-compliance
- tests.trivial-builders.references
- thonny
- topydo
- transifex-client
- trufflehog
- webmacs

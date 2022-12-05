From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] python310Packages.GitPython: 3.1.27 -> 3.1.29
Date: Mon, 05 Dec 2022 22:09:55 +0000
Message-ID: <198244.c1338243061@nixpkgs.nixlore.dev>
In-Reply-To: <198244@nixpkgs.nixlore.dev>
References: <198244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198244#issuecomment-1338243061
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 198244` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- archivebox
- invoice2data

  12 packages failed to build:

- python310Packages.dalle-mini
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-transformers
- python310Packages.textacy
- python310Packages.wandb
- python39Packages.dalle-mini
- python39Packages.spacy
- python39Packages.spacy-loggers
- python39Packages.spacy-transformers
- python39Packages.textacy
- python39Packages.wandb

  174 packages built:

- agda-pkg
- apache-airflow (python310Packages.apache-airflow)
- aws-sam-cli
- awslimitchecker
- buku
- checkov
- cmake-format
- conan
- csvs-to-sqlite
- dbx
- dvc
- dvc-with-remotes
- fdroidserver
- flitter
- git-privacy
- git-repo-updater
- git-up
- gruut (python310Packages.gruut)
- home-assistant-cli
- home-assistant-component-tests.gdacs
- home-assistant-component-tests.geo_rss_events
- home-assistant-component-tests.ign_sismologia
- home-assistant-component-tests.qld_bushfire
- home-assistant-component-tests.renault
- home-assistant-component-tests.unifiprotect
- keepmenu
- legit
- mathlibtools (python310Packages.mathlibtools)
- mlflow-server
- opentimestamps-client
- paperless-ngx
- parsedmarc (python310Packages.parsedmarc)
- pokete
- portmod
- prospector
- pylint (python310Packages.pylint)
- python310Packages.aio-georss-client
- python310Packages.aio-georss-gdacs
- python310Packages.angr
- python310Packages.angrcli
- python310Packages.angrop
- python310Packages.asf-search
- python310Packages.bandit
- python310Packages.cairo-lang
- python310Packages.cccolutils
- python310Packages.dateparser
- python310Packages.diff-cover
- python310Packages.dragonfly
- python310Packages.flask-common
- python310Packages.georss-client
- python310Packages.georss-generic-client
- python310Packages.georss-ign-sismologia-client
- python310Packages.georss-ingv-centro-nazionale-terremoti-client
- python310Packages.georss-nrcan-earthquakes-client
- python310Packages.georss-qld-bushfire-alert-client
- python310Packages.georss-tfs-incidents-client
- python310Packages.georss-wa-dfes-client
- python310Packages.git-sweep
- python310Packages.gitpython
- python310Packages.jupyterlab-git
- python310Packages.jupytext
- python310Packages.maya
- python310Packages.mkdocs-jupyter
- python310Packages.mlflow
- python310Packages.nbdime
- python310Packages.opentimestamps
- python310Packages.pipdeptree
- python310Packages.py-desmume
- python310Packages.pylint-celery
- python310Packages.pylint-django
- python310Packages.pylint-flask
- python310Packages.pylint-plugin-utils
- python310Packages.pyls-flake8
- python310Packages.pyls-isort
- python310Packages.pyls-spyder
- python310Packages.pylsp-mypy
- python310Packages.pynput
- python310Packages.pytest-pylint
- python310Packages.python-binance
- python310Packages.python-lsp-black
- python310Packages.python-lsp-server
- python310Packages.pyunifiprotect
- python310Packages.renault-api
- python310Packages.scmrepo
- python310Packages.secure
- python310Packages.setuptools-lint
- python310Packages.skytemple-dtef
- python310Packages.skytemple-files
- python310Packages.skytemple-ssb-debugger
- spyder (python310Packages.spyder)
- python310Packages.stytra
- python310Packages.tern
- python310Packages.tilequant
- python310Packages.versionfinder
- python310Packages.wktutils
- python39Packages.aio-georss-client
- python39Packages.aio-georss-gdacs
- python39Packages.angr
- python39Packages.angrcli
- python39Packages.angrop
- python39Packages.apache-airflow
- python39Packages.asf-search
- python39Packages.bandit
- python39Packages.cairo-lang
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
- python39Packages.gitpython
- python39Packages.gruut
- python39Packages.jupyterlab-git
- python39Packages.jupytext
- python39Packages.mathlibtools
- python39Packages.maya
- python39Packages.mkdocs-jupyter
- python39Packages.mlflow
- python39Packages.nbdime
- python39Packages.opentimestamps
- python39Packages.parsedmarc
- python39Packages.pipdeptree
- python39Packages.py-desmume
- python39Packages.pylint
- python39Packages.pylint-celery
- python39Packages.pylint-django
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
- python39Packages.pyunifiprotect
- python39Packages.renault-api
- python39Packages.scmrepo
- python39Packages.secure
- python39Packages.setuptools-lint
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files
- python39Packages.skytemple-ssb-debugger
- python39Packages.spyder
- python39Packages.stytra
- python39Packages.tern
- python39Packages.tilequant
- python39Packages.versionfinder
- python39Packages.wktutils
- remarkable-mouse
- skytemple
- snakemake
- sqlfluff
- streamdeck-ui
- streamlit
- terraform-compliance
- tests.testers.nixosTest-example
- thonny
- topydo
- transifex-client
- trufflehog
- tts
- unifi-protect-backup
- webmacs

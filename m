From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylama: 8.0.6 -> 8.3.6
Date: Tue, 28 Dec 2021 13:10:40 +0000
Message-ID: <152400.c1002098617@nixpkgs.nixlore.dev>
In-Reply-To: <152400@nixpkgs.nixlore.dev>
References: <152400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152400#issuecomment-1002098617
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 152400` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- cq-editor
- python38Packages.pyls-black
- python38Packages.pyls-mypy
- python38Packages.python-language-server
- python38Packages.rabbitpy
- python38Packages.spyder
- python39Packages.rabbitpy

  10 packages failed to build:

- markdown-anki-decks
- prospector
- python38Packages.pylint-django
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.pylint-django
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  156 packages built:

- apksigcopier
- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- buku
- cmake-format
- conan
- cve-bin-tool
- dvc-with-remotes
- esphome
- esptool
- flitter
- home-assistant
- pwndbg
- python38Packages.aioamqp
- python38Packages.authcaptureproxy
- python38Packages.avro-python3
- python38Packages.buildbot
- python38Packages.buildbot-full
- python38Packages.buildbot-ui
- python38Packages.diff-cover (python38Packages.diff_cover)
- python38Packages.dragonfly
- python38Packages.flake8-import-order
- python38Packages.gcsfs
- python38Packages.gensim
- python38Packages.google-cloud-asset
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-bigquery-datatransfer
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-datacatalog
- python38Packages.google-cloud-dataproc
- python38Packages.google-cloud-datastore
- python38Packages.google-cloud-dlp
- python38Packages.google-cloud-error-reporting
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-iot
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-language
- python38Packages.google-cloud-monitoring
- python38Packages.google-cloud-os-config
- python38Packages.google-cloud-pubsub
- python38Packages.google-cloud-redis
- python38Packages.google-cloud-secret-manager
- python38Packages.google-cloud-securitycenter
- python38Packages.google-cloud-spanner
- python38Packages.google-cloud-speech
- python38Packages.google-cloud-storage
- python38Packages.google-cloud-tasks
- python38Packages.google-cloud-texttospeech
- python38Packages.google-cloud-translate
- python38Packages.google-cloud-vision
- python38Packages.google-cloud-websecurityscanner
- python38Packages.google-nest-sdm
- python38Packages.hcloud
- python38Packages.hypothesmith
- python38Packages.isort
- python38Packages.libcst
- python38Packages.mypy-boto3-builder
- python38Packages.pamqp
- python38Packages.pathy
- python38Packages.phik
- python38Packages.pylama
- python38Packages.pylint
- python38Packages.pylint-celery
- python38Packages.pylint-flask
- python38Packages.pylint-plugin-utils
- python38Packages.pyls-flake8
- python38Packages.pyls-isort
- python38Packages.pyls-spyder
- python38Packages.pylsp-mypy
- python38Packages.pynput
- python38Packages.pytest-isort
- python38Packages.pytest-pylint
- python38Packages.python-lsp-black
- python38Packages.python-lsp-server
- python38Packages.pytile
- python38Packages.setuptools-lint
- python38Packages.smart-open (python38Packages.smart_open)
- python38Packages.teslajsonpy
- python38Packages.typer
- python38Packages.zimports
- python39Packages.aioamqp
- python39Packages.authcaptureproxy
- python39Packages.avro-python3
- python39Packages.diff-cover (python39Packages.diff_cover)
- python39Packages.diofant
- python39Packages.dragonfly
- python39Packages.flake8-import-order
- python39Packages.gcsfs
- python39Packages.gensim
- python39Packages.google-cloud-asset
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-bigquery-datatransfer
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-container
- python39Packages.google-cloud-datacatalog
- python39Packages.google-cloud-dataproc
- python39Packages.google-cloud-datastore
- python39Packages.google-cloud-dlp
- python39Packages.google-cloud-error-reporting
- python39Packages.google-cloud-iam
- python39Packages.google-cloud-iot
- python39Packages.google-cloud-kms
- python39Packages.google-cloud-language
- python39Packages.google-cloud-monitoring
- python39Packages.google-cloud-os-config
- python39Packages.google-cloud-pubsub
- python39Packages.google-cloud-redis
- python39Packages.google-cloud-secret-manager
- python39Packages.google-cloud-securitycenter
- python39Packages.google-cloud-spanner
- python39Packages.google-cloud-speech
- python39Packages.google-cloud-storage
- python39Packages.google-cloud-tasks
- python39Packages.google-cloud-texttospeech
- python39Packages.google-cloud-translate
- python39Packages.google-cloud-vision
- python39Packages.google-cloud-websecurityscanner
- python39Packages.google-nest-sdm
- python39Packages.hcloud
- python39Packages.hypothesmith
- python39Packages.isort
- python39Packages.libcst
- python39Packages.mypy-boto3-builder
- python39Packages.pamqp
- python39Packages.pathy
- python39Packages.phik
- python39Packages.pylama
- python39Packages.pylint
- python39Packages.pylint-celery
- python39Packages.pylint-flask
- python39Packages.pylint-plugin-utils
- python39Packages.pyls-flake8
- python39Packages.pyls-isort
- python39Packages.pyls-spyder
- python39Packages.pylsp-mypy
- python39Packages.pynput
- python39Packages.pytest-isort
- python39Packages.pytest-pylint
- python39Packages.python-lsp-black
- python39Packages.python-lsp-server
- python39Packages.pytile
- python39Packages.setuptools-lint
- python39Packages.smart-open (python39Packages.smart_open)
- python39Packages.teslajsonpy
- python39Packages.typer
- python39Packages.zimports
- remarkable-mouse
- snakemake
- sqlfluff
- thonny
- todoman
- topydo

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.types-setuptools: 65.5.0.3 -> 65.6.0.0, python310Packages.types-colorama: 0.4.15.3 -> 0.4.15.4
Date: Sat, 26 Nov 2022 14:09:46 +0000
Message-ID: <202419.c1328053243@nixpkgs.nixlore.dev>
In-Reply-To: <202419@nixpkgs.nixlore.dev>
References: <202419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202419#issuecomment-1328053243
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 202419` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python310Packages.pyls-mypy
- python310Packages.tvdb_api
- python39Packages.pyls-mypy
- python39Packages.tvdb_api
- truvari
- tvnamer

  16 packages failed to build:

- napari (python310Packages.napari)
- python310Packages.angrop
- python310Packages.dragonfly
- python310Packages.magicgui
- python310Packages.napari-npe2
- python310Packages.psygnal
- python310Packages.pylsp-mypy
- python310Packages.pytest-mypy-plugins
- python39Packages.angrop
- python39Packages.dragonfly
- python39Packages.magicgui
- python39Packages.napari
- python39Packages.napari-npe2
- python39Packages.psygnal
- python39Packages.pylsp-mypy
- python39Packages.pytest-mypy-plugins

  189 packages built:

- adl
- anime-downloader
- apache-airflow (python310Packages.apache-airflow)
- autosuspend
- azure-cli
- barman
- beautysh
- buku
- checkov
- chia
- cmake-format
- coconut (python310Packages.coconut)
- conan
- cryptop
- cura
- cve-bin-tool
- cyclonedx-python
- datadog-agent
- datadog-process-agent
- dvc-with-remotes
- flitter
- home-assistant-component-tests.plugwise
- home-assistant-component-tests.sia
- isort (python310Packages.isort)
- json-schema-for-humans (python310Packages.json-schema-for-humans)
- keepmenu
- mnamer
- mycli
- mypy (python310Packages.mypy)
- nix-pin
- paperless-ngx
- parsedmarc (python310Packages.parsedmarc)
- pgadmin4
- pip-audit
- pokete
- portmod
- prospector
- pwndbg
- pylint (python310Packages.pylint)
- python310Packages.adlfs
- python310Packages.aiokef
- python310Packages.algebraic-data-types
- python310Packages.angr
- python310Packages.angrcli
- python310Packages.applicationinsights
- python310Packages.avro-python3
- python310Packages.azure-identity
- python310Packages.baselines
- python310Packages.betterproto
- python310Packages.cairo-lang
- python310Packages.cattrs
- python310Packages.concurrent-log-handler
- python310Packages.cyclonedx-python-lib
- python310Packages.dataclasses-json
- python310Packages.diff-cover
- python310Packages.diofant
- python310Packages.django-stubs
- python310Packages.duckdb
- python310Packages.duckdb-engine
- python310Packages.fingerprints
- python310Packages.flake8-import-order
- python310Packages.globus-sdk
- python310Packages.gradient
- python310Packages.ibis-framework
- python310Packages.ics
- python310Packages.immutables
- python310Packages.jupytext
- python310Packages.mkdocs-jupyter
- python310Packages.msal-extensions
- python310Packages.mypy-boto3-builder
- python310Packages.numpy-stl
- python310Packages.pipdeptree
- python310Packages.pixelmatch
- python310Packages.plugwise
- python310Packages.portalocker
- python310Packages.progressbar2
- python310Packages.pylama
- python310Packages.pylint-celery
- python310Packages.pylint-django
- python310Packages.pylint-flask
- python310Packages.pylint-plugin-utils
- python310Packages.pyls-flake8
- python310Packages.pyls-isort
- python310Packages.pyls-spyder
- python310Packages.pynput
- python310Packages.pysiaalarm
- python310Packages.pysychonaut
- python310Packages.pytest-isort
- python310Packages.pytest-mypy
- python310Packages.pytest-pylint
- python310Packages.python-lsp-black
- python310Packages.python-lsp-server
- python310Packages.python-utils
- python310Packages.requests-cache
- python310Packages.requirements-parser
- python310Packages.scancode-toolkit
- python310Packages.setuptools-lint
- spyder (python310Packages.spyder)
- python310Packages.spyse-python
- python310Packages.sqlglot
- python310Packages.statmake
- python310Packages.tatsu
- python310Packages.typed-settings
- python310Packages.types-colorama
- python310Packages.types-setuptools
- python310Packages.typical
- python310Packages.zimports
- python39Packages.adlfs
- python39Packages.aiokef
- python39Packages.algebraic-data-types
- python39Packages.angr
- python39Packages.angrcli
- python39Packages.apache-airflow
- python39Packages.applicationinsights
- python39Packages.avro-python3
- python39Packages.azure-identity
- python39Packages.baselines
- python39Packages.betterproto
- python39Packages.cairo-lang
- python39Packages.cattrs
- python39Packages.coconut
- python39Packages.concurrent-log-handler
- python39Packages.cyclonedx-python-lib
- python39Packages.dataclasses-json
- python39Packages.diff-cover
- python39Packages.diofant
- python39Packages.django-stubs
- python39Packages.duckdb
- python39Packages.duckdb-engine
- python39Packages.fingerprints
- python39Packages.flake8-import-order
- python39Packages.globus-sdk
- python39Packages.gradient
- python39Packages.ibis-framework
- python39Packages.immutables
- python39Packages.isort
- python39Packages.json-schema-for-humans
- python39Packages.jupytext
- python39Packages.mkdocs-jupyter
- python39Packages.msal-extensions
- python39Packages.mypy
- python39Packages.numpy-stl
- python39Packages.parsedmarc
- python39Packages.pipdeptree
- python39Packages.pixelmatch
- python39Packages.plugwise
- python39Packages.portalocker
- python39Packages.progressbar2
- python39Packages.pylama
- python39Packages.pylint
- python39Packages.pylint-celery
- python39Packages.pylint-django
- python39Packages.pylint-flask
- python39Packages.pylint-plugin-utils
- python39Packages.pyls-flake8
- python39Packages.pyls-isort
- python39Packages.pyls-spyder
- python39Packages.pynput
- python39Packages.pysiaalarm
- python39Packages.pysychonaut
- python39Packages.pytest-isort
- python39Packages.pytest-mypy
- python39Packages.pytest-pylint
- python39Packages.python-lsp-black
- python39Packages.python-lsp-server
- python39Packages.python-utils
- python39Packages.requests-cache
- python39Packages.requirements-parser
- python39Packages.scancode-toolkit
- python39Packages.setuptools-lint
- python39Packages.spyder
- python39Packages.sqlglot
- python39Packages.statmake
- python39Packages.typed-settings
- python39Packages.types-colorama
- python39Packages.types-setuptools
- python39Packages.zimports
- qtile
- remarkable-mouse
- sqlfluff
- streamdeck-ui
- sublime-music
- thonny
- todoman
- topydo
- ulauncher
- vimPlugins.vim-isort
- vscode-extensions.ms-python.python
- zfs-replicate

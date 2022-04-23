From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 0.12.9 -> 0.12.12
Date: Sat, 23 Apr 2022 20:29:03 +0000
Message-ID: <169869.c1107644186@nixpkgs.nixlore.dev>
In-Reply-To: <169869@nixpkgs.nixlore.dev>
References: <169869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169869#issuecomment-1107644186
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169869` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python310Packages.hug
- python310Packages.tumpa
- python39Packages.hug
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  113 packages failed to build:

- alerta-server
- appthreat-depscan
- chia
- cura
- gns3-gui
- gns3-server
- home-assistant-component-tests.discord
- home-assistant-component-tests.sentry
- mailman
- moodle-dl
- moz-phab
- netbox
- octoprint
- openai (python39Packages.openai)
- pylode
- python310Packages.adblock
- python310Packages.aiohttp-apispec
- python310Packages.appthreat-vulnerability-db
- python310Packages.bitcoinrpc
- python310Packages.clvm-rs
- python310Packages.cramjam
- python310Packages.datafusion
- python310Packages.django-graphiql-debug-toolbar
- python310Packages.falcon
- python310Packages.fastdiff
- python310Packages.graphene
- python310Packages.graphene-django
- python310Packages.johnnycanencrypt
- python310Packages.jupyterlab
- python310Packages.jupyterlab-git
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab_server
- python310Packages.jupytext
- python310Packages.mailman
- python310Packages.mailman-hyperkitty
- python310Packages.nextcord
- python310Packages.openapi-core
- python310Packages.orjson
- python310Packages.ormar
- python310Packages.polars
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python310Packages.qiskit-terra
- python310Packages.retworkx
- python310Packages.snapshottest
- python310Packages.typical
- python310Packages.wasmer (python310Packages.wasmerPackages.wasmer)
- python310Packages.wasmer-compiler-cranelift (python310Packages.wasmerPackages.wasmer-compiler-cranelift)
- python310Packages.wasmer-compiler-llvm (python310Packages.wasmerPackages.wasmer-compiler-llvm)
- python310Packages.wasmer-compiler-singlepass (python310Packages.wasmerPackages.wasmer-compiler-singlepass)
- python310Packages.webargs
- python39Packages.adblock
- python39Packages.aiohttp-apispec
- python39Packages.apache-beam
- python39Packages.appthreat-vulnerability-db
- python39Packages.bitcoinrpc
- python39Packages.clvm-rs
- python39Packages.cramjam
- python39Packages.datafusion
- python39Packages.datashader
- python39Packages.django-graphiql-debug-toolbar
- python39Packages.django-rq
- python39Packages.elegy
- python39Packages.falcon
- python39Packages.fastdiff
- python39Packages.fastparquet
- python39Packages.flax
- python39Packages.graphene
- python39Packages.graphene-django
- python39Packages.intake
- python39Packages.intake-parquet
- python39Packages.johnnycanencrypt
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab-lsp
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.mailman
- python39Packages.mailman-hyperkitty
- python39Packages.nextcord
- python39Packages.openapi-core
- python39Packages.optax
- python39Packages.orjson
- python39Packages.ormar
- python39Packages.polars
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-finance
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-machine-learning
- python39Packages.qiskit-nature
- python39Packages.qiskit-optimization
- python39Packages.qiskit-terra
- python39Packages.retworkx
- python39Packages.sentry-sdk
- python39Packages.snapshottest
- python39Packages.spacy-loggers
- python39Packages.tensorflow-datasets
- python39Packages.treex
- python39Packages.tumpa
- python39Packages.typical
- python39Packages.wandb
- python39Packages.wasmer (python39Packages.wasmerPackages.wasmer)
- python39Packages.wasmer-compiler-llvm (python39Packages.wasmerPackages.wasmer-compiler-llvm)
- python39Packages.webargs
- qutebrowser
- theharvester
- tribler

  3 packages built:

- maturin
- python39Packages.wasmer-compiler-cranelift (python39Packages.wasmerPackages.wasmer-compiler-cranelift)
- python39Packages.wasmer-compiler-singlepass (python39Packages.wasmerPackages.wasmer-compiler-singlepass)

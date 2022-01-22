From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: 3.6.5 -> 3.6.6
Date: Sat, 22 Jan 2022 17:36:10 +0000
Message-ID: <156175.c1019315701@nixpkgs.nixlore.dev>
In-Reply-To: <156175@nixpkgs.nixlore.dev>
References: <156175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156175#issuecomment-1019315701
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 156175` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.hug
- python39Packages.hug

  24 packages failed to build:

- moz-phab
- python310Packages.apache-beam
- python310Packages.django-rq
- python310Packages.falcon
- python310Packages.jupyterlab
- python310Packages.jupyterlab-git
- python310Packages.jupyterlab_server
- python310Packages.jupytext
- python310Packages.mailman
- python310Packages.mailman-hyperkitty
- python310Packages.openapi-core
- python310Packages.ormar
- python310Packages.sentry-sdk
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-transformers
- python310Packages.tensorflow-datasets
- python310Packages.textacy
- python310Packages.wandb
- python310Packages.webargs
- python39Packages.ormar
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  32 packages built:

- alerta-server
- cura
- gns3-gui
- gns3-server
- home-assistant-component-tests.sentry
- mailman
- moodle-dl
- octoprint
- pylode
- python310Packages.bitcoinrpc
- python310Packages.orjson
- python310Packages.typical
- python39Packages.apache-beam
- python39Packages.bitcoinrpc
- python39Packages.django-rq
- python39Packages.falcon
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.mailman
- python39Packages.mailman-hyperkitty
- python39Packages.openapi-core
- python39Packages.orjson
- python39Packages.sentry-sdk
- python39Packages.spacy-loggers
- python39Packages.tensorflow-datasets
- python39Packages.typical
- python39Packages.wandb
- python39Packages.webargs
- theharvester
- tribler

> Commit message should be:
>
> ```shell
> python3Packages.orjson: 3.6.5 -> 3.6.6
> ```
Fixed!

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.httpx: 0.19.0 -> 0.21.1
Date: Sat, 13 Nov 2021 14:39:53 +0000
Message-ID: <141974.c968078741@nixpkgs.nixlore.dev>
In-Reply-To: <141974@nixpkgs.nixlore.dev>
References: <141974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141974#issuecomment-968078741
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wondering if this is too big before the branch-off. I'd be fine with this going to staging though.

Result of `nixpkgs-review pr 141974` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python38Packages.hug
- python38Packages.pytest-sanic
- python39Packages.hug
- python39Packages.pytest-sanic

  10 packages failed to build:

- dyndnsc
- home-assistant
- python38Packages.datasette-template-sql
- python39Packages.datasette-template-sql
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.json-logging
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing

  105 packages built:

- apache-airflow (python39Packages.apache-airflow)
- datasette (python39Packages.datasette)
- faraday-cli
- gigalixir (python39Packages.gigalixir)
- lexicon
- mailman
- odoo
- pylode
- python38Packages.amcrest
- python38Packages.apache-airflow
- python38Packages.asyncwhois
- python38Packages.authcaptureproxy
- python38Packages.axis
- python38Packages.cirq
- python38Packages.cirq-rigetti
- python38Packages.datasette
- python38Packages.denonavr
- python38Packages.dependency-injector
- python38Packages.elmax
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.envoy-reader
- python38Packages.falcon
- python38Packages.fastapi
- python38Packages.gigalixir
- python38Packages.ha-philipsjs
- python38Packages.httpx
- python38Packages.httpx-ntlm
- python38Packages.httpx-socks
- python38Packages.iotawattpy
- python38Packages.ipfshttpclient
- python38Packages.ismartgate
- python38Packages.json-logging
- python38Packages.jupyterlab
- python38Packages.jupyterlab-git
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.mailman (python39Packages.mailman)
- python38Packages.openapi-core
- python38Packages.pylitterbot
- python38Packages.pypoint
- python38Packages.pyquil
- python38Packages.pyrmvtransport
- python38Packages.pytest-httpx
- python38Packages.qcs-api-client
- python38Packages.respx
- python38Packages.rollbar
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-testing
- python38Packages.simple-rest-client
- python38Packages.slowapi
- python38Packages.sunpy
- python38Packages.teslajsonpy
- python38Packages.total-connect-client
- python38Packages.webargs
- python38Packages.whodap
- python38Packages.youtube-search-python
- python38Packages.zeep
- python39Packages.amcrest
- python39Packages.asyncwhois
- python39Packages.authcaptureproxy
- python39Packages.axis
- python39Packages.cirq
- python39Packages.cirq-rigetti
- python39Packages.denonavr
- python39Packages.dependency-injector
- python39Packages.elmax
- python39Packages.envoy-reader
- python39Packages.falcon
- python39Packages.fastapi
- python39Packages.ha-philipsjs
- python39Packages.httpx
- python39Packages.httpx-ntlm
- python39Packages.httpx-socks
- python39Packages.iotawattpy
- python39Packages.ipfshttpclient
- python39Packages.ismartgate
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.mailman-hyperkitty
- python39Packages.openapi-core
- python39Packages.pylitterbot
- python39Packages.pypoint
- python39Packages.pyquil
- python39Packages.pyrmvtransport
- python39Packages.pytest-httpx
- python39Packages.qcs-api-client
- python39Packages.respx
- python39Packages.rollbar
- python39Packages.simple-rest-client
- python39Packages.slowapi
- python39Packages.sunpy
- python39Packages.teslajsonpy
- python39Packages.total-connect-client
- python39Packages.webargs
- python39Packages.whodap
- python39Packages.youtube-search-python
- python39Packages.zeep
- soco-cli
- theharvester
- wapiti
- ytmdl

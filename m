From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anyio: 3.3.1 -> 3.3.2
Date: Fri, 12 Nov 2021 10:51:28 +0000
Message-ID: <139811.c967006729@nixpkgs.nixlore.dev>
In-Reply-To: <139811@nixpkgs.nixlore.dev>
References: <139811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139811#issuecomment-967006729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 139811` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- python38Packages.PyRMVtransport
- python38Packages.pytest-sanic
- python39Packages.PyRMVtransport
- python39Packages.pytest-sanic

  2 packages failed to build and already failed to build on hydra master:

- python38Packages.datasette-template-sql: log was empty
- python39Packages.datasette-template-sql: log was empty

  3 packages failed to build and are new build failures:

- python38Packages.httpx-socks: log was empty
- python39Packages.httpx-socks: log was empty
- wapiti: log was empty

92 packages built:

- apache-airflow (python39Packages.apache-airflow)
- datasette (python39Packages.datasette)
- dyndnsc
- esphome
- faraday-cli
- home-assistant
- lexicon
- platformio
- python38Packages.amcrest
- python38Packages.anyio
- python38Packages.apache-airflow
- python38Packages.authcaptureproxy
- python38Packages.axis
- python38Packages.datasette
- python38Packages.denonavr
- python38Packages.dependency-injector
- python38Packages.elmax
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.envoy-reader
- python38Packages.fastapi
- python38Packages.ha-philipsjs
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.httpx-ntlm
- python38Packages.iotawattpy
- python38Packages.ipfshttpclient
- python38Packages.ircrobots
- python38Packages.ismartgate
- python38Packages.json-logging
- python38Packages.jupyter_server
- python38Packages.jupyterlab
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.nbclassic
- python38Packages.pylitterbot
- python38Packages.pypoint
- python38Packages.pytest-httpx
- python38Packages.respx
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-testing
- python38Packages.simple-rest-client
- python38Packages.slowapi
- python38Packages.starlette
- python38Packages.sunpy
- python38Packages.teslajsonpy
- python38Packages.total-connect-client
- python38Packages.youtube-search-python
- python38Packages.zeep
- python39Packages.amcrest
- python39Packages.anyio
- python39Packages.authcaptureproxy
- python39Packages.axis
- python39Packages.denonavr
- python39Packages.dependency-injector
- python39Packages.elmax
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.envoy-reader
- python39Packages.fastapi
- python39Packages.ha-philipsjs
- python39Packages.httpcore
- python39Packages.httpx
- python39Packages.httpx-ntlm
- python39Packages.iotawattpy
- python39Packages.ipfshttpclient
- python39Packages.ircrobots
- python39Packages.ismartgate
- python39Packages.json-logging
- python39Packages.jupyter_server
- python39Packages.jupyterlab
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.nbclassic
- python39Packages.pylitterbot
- python39Packages.pypoint
- python39Packages.pytest-httpx
- python39Packages.respx
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing
- python39Packages.simple-rest-client
- python39Packages.slowapi
- python39Packages.starlette
- python39Packages.sunpy
- python39Packages.teslajsonpy
- python39Packages.total-connect-client
- python39Packages.youtube-search-python
- python39Packages.zeep
- theharvester
- ytmdl

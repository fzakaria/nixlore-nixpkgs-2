From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anyio: 3.3.0 -> 3.3.1
Date: Fri, 10 Sep 2021 01:00:23 +0000
Message-ID: <137211.c916550112@nixpkgs.nixlore.dev>
In-Reply-To: <137211@nixpkgs.nixlore.dev>
References: <137211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137211#issuecomment-916550112
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137211` at 79861edf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- home-assistant <https://gist.github.com/3458589bcba6f0098fa2a53b5a712124>
- python38Packages.apache-airflow <https://gist.github.com/d5fb0fd88b8ad9a1f39d10a4f684d7d6>
- python39Packages.apache-airflow <https://gist.github.com/765029dc6e696a3d5e74e8690a9bf75f>

  2 packages skipped due to time constraints:

- apache-airflow
- python39Packages.teslajsonpy

  86 packages built successfully:

- datasette (python39Packages.datasette)
- dyndnsc
- lexicon
- python38Packages.PyRMVtransport
- python38Packages.anyio
- python38Packages.authcaptureproxy
- python38Packages.axis
- python38Packages.datasette
- python38Packages.datasette-template-sql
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
- python38Packages.httpx-socks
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
- python38Packages.pytest-sanic
- python38Packages.respx
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-testing
- python38Packages.slowapi
- python38Packages.sunpy
- python38Packages.teslajsonpy
- python38Packages.total-connect-client
- python38Packages.youtube-search-python
- python38Packages.zeep
- python39Packages.PyRMVtransport
- python39Packages.anyio
- python39Packages.authcaptureproxy
- python39Packages.axis
- python39Packages.datasette-template-sql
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
- python39Packages.httpx-socks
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
- python39Packages.pytest-sanic
- python39Packages.respx
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing
- python39Packages.slowapi
- python39Packages.sunpy
- python39Packages.total-connect-client
- python39Packages.youtube-search-python
- python39Packages.zeep
- theharvester
- wapiti
- ytmdl

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

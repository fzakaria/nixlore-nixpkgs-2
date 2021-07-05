From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anyio: 3.2.0 -> 3.2.1
Date: Mon, 05 Jul 2021 23:49:32 +0000
Message-ID: <128902.c874371635@nixpkgs.nixlore.dev>
In-Reply-To: <128902@nixpkgs.nixlore.dev>
References: <128902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128902#issuecomment-874371635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 128902` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build and already failed to build on hydra master:

- dyndnsc: log was empty
- lexicon: log was empty
- python38Packages.authcaptureproxy: log was empty
- python38Packages.dependency-injector: log was empty
- python38Packages.fastapi: log was empty
- python38Packages.ipfshttpclient: log was empty
- python38Packages.json-logging: log was empty
- python38Packages.teslajsonpy: log was empty
- python39Packages.authcaptureproxy: log was empty
- python39Packages.dependency-injector: log was empty
- python39Packages.fastapi: log was empty
- python39Packages.ipfshttpclient: log was empty
- python39Packages.json-logging: log was empty
- python39Packages.teslajsonpy: log was empty

61 packages built:

- datasette (python38Packages.datasette)
- home-assistant
- python38Packages.PyRMVtransport
- python38Packages.anyio
- python38Packages.axis
- python38Packages.denonavr
- python38Packages.elmax
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.envoy-reader
- python38Packages.ha-philipsjs
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.ircrobots
- python38Packages.ismartgate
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
- python38Packages.sunpy
- python38Packages.total-connect-client
- python38Packages.zeep
- python39Packages.PyRMVtransport
- python39Packages.anyio
- python39Packages.axis
- python39Packages.datasette
- python39Packages.denonavr
- python39Packages.elmax
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.envoy-reader
- python39Packages.ha-philipsjs
- python39Packages.httpcore
- python39Packages.httpx
- python39Packages.ircrobots
- python39Packages.ismartgate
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
- python39Packages.sunpy
- python39Packages.total-connect-client
- python39Packages.zeep

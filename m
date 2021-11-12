From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphviz: 0.17 -> 0.18
Date: Fri, 12 Nov 2021 14:55:14 +0000
Message-ID: <145595.c967178151@nixpkgs.nixlore.dev>
In-Reply-To: <145595@nixpkgs.nixlore.dev>
References: <145595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145595#issuecomment-967178151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 145595` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

13 packages marked as broken and skipped:

- bareos
- cwltool
- pepper
- python38Packages.dask-xgboost
- python38Packages.optuna
- python38Packages.schema-salad
- python38Packages.tvdb_api
- python39Packages.dask-xgboost
- python39Packages.optuna
- python39Packages.schema-salad
- python39Packages.tvdb_api
- tribler
- tvnamer

  6 packages failed to build and already failed to build on hydra master:

- home-assistant: log was empty
- ioccheck: log was empty
- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aqua: log was empty
- python39Packages.qiskit: log was empty
- python39Packages.qiskit-aqua: log was empty

137 packages built:

- apache-airflow (python39Packages.apache-airflow)
- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- cmake-language-server
- cryptop
- flexget
- lexicon
- mnamer
- mnemosyne
- poetry2conda (python39Packages.poetry2conda)
- python38Packages.WSME
- python38Packages.aioeafm
- python38Packages.aiogithubapi
- python38Packages.aiomodernforms
- python38Packages.amqtt
- python38Packages.apache-airflow
- python38Packages.aria2p
- python38Packages.backoff
- python38Packages.cachecontrol
- python38Packages.catboost
- python38Packages.censys
- python38Packages.cherrypy
- python38Packages.consonance
- python38Packages.diagrams
- python38Packages.dissononce
- python38Packages.einops
- python38Packages.geocachingapi
- python38Packages.graphviz
- python38Packages.hypothesis-auto
- python38Packages.junos-eznc
- python38Packages.mapbox
- python38Packages.mxnet
- python38Packages.myjwt
- python38Packages.objgraph
- python38Packages.poetry
- python38Packages.poetry2conda
- python38Packages.pyairnow
- python38Packages.pyalgotrade
- python38Packages.pyiqvia
- python38Packages.pylxd
- python38Packages.pyopenuv
- python38Packages.pyprosegur
- python38Packages.pysnow
- python38Packages.pysychonaut
- python38Packages.python-miio
- python38Packages.pytm
- python38Packages.qiskit-aer
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.questionary
- python38Packages.requests-cache
- python38Packages.retworkx
- python38Packages.roombapy
- python38Packages.scikit-bio
- python38Packages.simplisafe-python
- python38Packages.skidl
- python38Packages.soco
- python38Packages.streamz
- python38Packages.teslajsonpy
- python38Packages.toonapi
- python38Packages.transitions
- python38Packages.url-normalize
- python38Packages.velbus-aio
- python38Packages.versionfinder
- python38Packages.wled
- python38Packages.ws4py
- python38Packages.xdot
- python38Packages.xgboost
- python38Packages.yalesmartalarmclient
- python38Packages.yowsup
- python39Packages.aioeafm
- python39Packages.aiogithubapi
- python39Packages.aiomodernforms
- python39Packages.amqtt
- python39Packages.aria2p
- python39Packages.backoff
- python39Packages.cachecontrol
- python39Packages.catboost
- python39Packages.censys
- python39Packages.cherrypy
- python39Packages.consonance
- python39Packages.diagrams
- python39Packages.dissononce
- python39Packages.einops
- python39Packages.geocachingapi
- python39Packages.graphviz
- python39Packages.hypothesis-auto
- python39Packages.junos-eznc
- python39Packages.mapbox
- python39Packages.mxnet
- python39Packages.myjwt
- python39Packages.objgraph
- python39Packages.poetry
- python39Packages.pyairnow
- python39Packages.pyalgotrade
- python39Packages.pyiqvia
- python39Packages.pylxd
- python39Packages.pyopenuv
- python39Packages.pyprosegur
- python39Packages.pysnow
- python39Packages.pysychonaut
- python39Packages.python-miio
- python39Packages.pytm
- python39Packages.qiskit-aer
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.questionary
- python39Packages.requests-cache
- python39Packages.retworkx
- python39Packages.roombapy
- python39Packages.scikit-bio
- python39Packages.simplisafe-python
- python39Packages.skidl
- python39Packages.soco
- python39Packages.streamz
- python39Packages.teslajsonpy
- python39Packages.toonapi
- python39Packages.transitions
- python39Packages.url-normalize
- python39Packages.velbus-aio
- python39Packages.versionfinder
- python39Packages.wled
- python39Packages.ws4py
- xdot (python39Packages.xdot)
- python39Packages.xgboost
- python39Packages.yalesmartalarmclient
- python39Packages.yowsup
- quark-engine
- sabnzbd
- sambaFull (samba4Full)
- soco-cli
- tebreak
- theharvester

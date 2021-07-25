From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphviz: 0.16 -> 0.17
Date: Sun, 25 Jul 2021 22:25:41 +0000
Message-ID: <131426.c886266236@nixpkgs.nixlore.dev>
In-Reply-To: <131426@nixpkgs.nixlore.dev>
References: <131426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131426#issuecomment-886266236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 131426` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- bareos
- pepper
- python38Packages.dask-xgboost
- python38Packages.optuna
- python39Packages.dask-xgboost
- python39Packages.optuna
- tribler

  6 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- python38Packages.WSME: log was empty
- python38Packages.apache-airflow: log was empty
- python38Packages.diagrams: log was empty
- python39Packages.apache-airflow: log was empty
- python39Packages.diagrams: log was empty

71 packages built:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- flexget
- home-assistant
- libceph
- mnemosyne
- python38Packages.amqtt
- python38Packages.catboost
- python38Packages.cherrypy
- python38Packages.consonance
- python38Packages.dissononce
- python38Packages.graphviz
- python38Packages.hbmqtt
- python38Packages.junos-eznc
- python38Packages.mxnet
- python38Packages.objgraph
- python38Packages.pyalgotrade
- python38Packages.pylxd
- python38Packages.pyro-ppl
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.retworkx
- python38Packages.roombapy
- python38Packages.skidl
- python38Packages.soco
- python38Packages.streamz
- python38Packages.transitions
- python38Packages.ws4py
- python38Packages.xdot
- python38Packages.xgboost
- python38Packages.yowsup
- python39Packages.amqtt
- python39Packages.catboost
- python39Packages.cherrypy
- python39Packages.consonance
- python39Packages.dissononce
- python39Packages.graphviz
- python39Packages.junos-eznc
- python39Packages.mxnet
- python39Packages.objgraph
- python39Packages.pyalgotrade
- python39Packages.pylxd
- python39Packages.pyro-ppl
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.retworkx
- python39Packages.roombapy
- python39Packages.skidl
- python39Packages.soco
- python39Packages.streamz
- python39Packages.transitions
- python39Packages.ws4py
- xdot (python39Packages.xdot)
- python39Packages.xgboost
- python39Packages.yowsup
- qemu_full
- sabnzbd
- sambaFull (samba4Full)

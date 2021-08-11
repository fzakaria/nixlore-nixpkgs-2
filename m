From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.websocket-client: 1.1.0 -> 1.2.0
Date: Wed, 11 Aug 2021 13:34:48 +0000
Message-ID: <133461.c896832590@nixpkgs.nixlore.dev>
In-Reply-To: <133461@nixpkgs.nixlore.dev>
References: <133461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133461#issuecomment-896832590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 133461` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages marked as broken and skipped:

- awsebcli
- mlflow-server
- python38Packages.mlflow
- python38Packages.rl-coach
- python39Packages.mlflow
- python39Packages.rl-coach

  14 packages failed to build and already failed to build on hydra master:

- aws-sam-cli: log was empty
- octoprint: log was empty
- onionshare: log was empty
- onionshare-gui: log was empty
- python38Packages.gradient: log was empty
- python38Packages.pathy: log was empty
- python38Packages.spacy: log was empty
- python38Packages.spacy-transformers: log was empty
- python38Packages.textacy: log was empty
- python39Packages.gradient: log was empty
- python39Packages.pathy: log was empty
- python39Packages.spacy: log was empty
- python39Packages.spacy-transformers: log was empty
- python39Packages.textacy: log was empty

131 packages built:

- appdaemon
- arion
- azure-cli
- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- docker-compose
- errbot
- giara
- home-assistant
- jellyfin-mpv-shim
- ledger_agent (python39Packages.ledger_agent)
- mpfshell
- opsdroid
- plex-mpv-shim
- python38Packages.aioambient
- python38Packages.aria2p
- python38Packages.buildbot
- python38Packages.buildbot-full
- python38Packages.buildbot-ui
- python38Packages.celery
- python38Packages.devolo-home-control-api
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.docker
- python38Packages.docker-py
- python38Packages.dockerspawner
- python38Packages.flask-socketio
- python38Packages.flower
- python38Packages.gensim
- python38Packages.homematicip
- python38Packages.ibm-watson
- python38Packages.jellyfin-apiclient-python
- python38Packages.jupyter-repo2docker
- python38Packages.jupyter_server
- python38Packages.jupyterlab
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.kubernetes
- python38Packages.ledger_agent
- python38Packages.ledgerblue
- python38Packages.libsoundtouch
- python38Packages.moto
- python38Packages.nbclassic
- python38Packages.openshift
- python38Packages.plexapi
- python38Packages.praw
- python38Packages.pushbullet
- python38Packages.pyfireservicerota
- python38Packages.python-engineio
- python38Packages.python-mpv-jsonipc
- python38Packages.python-socketio
- python38Packages.roonapi
- python38Packages.runway-python
- python38Packages.samsungctl
- python38Packages.samsungtvws
- python38Packages.sense-energy
- python38Packages.slack-sdk
- python38Packages.slackclient
- python38Packages.smart-open
- python38Packages.sopel
- python38Packages.tensorboardx
- python38Packages.tern
- python38Packages.waterfurnace
- python38Packages.websocket-client
- python39Packages.aioambient
- python39Packages.aria2p
- python39Packages.celery
- python39Packages.devolo-home-control-api
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.docker
- python39Packages.docker-py
- python39Packages.dockerspawner
- python39Packages.flask-socketio
- python39Packages.flower
- python39Packages.gensim
- python39Packages.homematicip
- python39Packages.ibm-watson
- python39Packages.jellyfin-apiclient-python
- python39Packages.jupyter-repo2docker
- python39Packages.jupyter_server
- python39Packages.jupyterlab
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.kubernetes
- python39Packages.ledgerblue
- python39Packages.libsoundtouch
- python39Packages.moto
- python39Packages.nbclassic
- python39Packages.openshift
- python39Packages.plexapi
- python39Packages.praw
- python39Packages.pushbullet
- python39Packages.pyfireservicerota
- python39Packages.python-engineio
- python39Packages.python-mpv-jsonipc
- python39Packages.python-socketio
- python39Packages.roonapi
- python39Packages.runway-python
- python39Packages.samsungctl
- python39Packages.samsungtvws
- python39Packages.sense-energy
- python39Packages.slack-sdk
- python39Packages.slackclient
- python39Packages.smart-open
- python39Packages.sopel
- python39Packages.tensorboardx
- python39Packages.tern
- python39Packages.waterfurnace
- python39Packages.websocket-client
- snakemake
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
- streamlink
- streamlink-twitch-gui-bin
- toil
- tts
- ulauncher
- urlwatch
- weechatScripts.wee-slack
- zeronet

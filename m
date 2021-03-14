From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.websocket_client: 0.57.0 -> 0.58.0, python3Packages.devolo-home-control-api: 0.16.0 -> 0.17.0
Date: Sun, 14 Mar 2021 16:36:40 +0000
Message-ID: <116265.c798937826@nixpkgs.nixlore.dev>
In-Reply-To: <116265@nixpkgs.nixlore.dev>
References: <116265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116265#issuecomment-798937826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116265` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages marked as broken and skipped:

- awsebcli
- mlflow-server
- python38Packages.flower
- python38Packages.mlflow
- python38Packages.rl-coach
- python39Packages.flower
- python39Packages.mlflow
- python39Packages.rl-coach

  1 package failed to build and already failed to build on hydra master:

- python38Packages.gradient: log was empty

  1 package failed to build and are new build failure:

- appdaemon: plain log <https://termbin.com/cour>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/f088ac96f02f7a70d9e7bb17a4583cf2/raw/index.html>

94 packages built:

- arion
- aws-sam-cli
- azure-cli
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- dd-agent
- docker-compose
- errbot
- fdroidserver
- jellyfin-mpv-shim
- ledger_agent (python38Packages.ledger_agent)
- mpfshell
- octoprint
- onionshare
- onionshare-gui
- patroni
- plex-mpv-shim
- python38Packages.aioambient
- python38Packages.aria2p
- python38Packages.celery
- python38Packages.devolo-home-control-api
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.docker
- python38Packages.docker-py
- python38Packages.dockerspawner
- python38Packages.flask-socketio
- python38Packages.jellyfin-apiclient-python
- python38Packages.jupyter-repo2docker
- python38Packages.kubernetes
- python38Packages.ledgerblue
- python38Packages.libsoundtouch
- python38Packages.moto
- python38Packages.plexapi
- python38Packages.praw
- python38Packages.pushbullet
- python38Packages.python-engineio
- python38Packages.python-engineio_3
- python38Packages.python-mpv-jsonipc
- python38Packages.python-socketio
- python38Packages.python-socketio_4
- python38Packages.samsungctl
- python38Packages.samsungtvws
- python38Packages.slack-sdk
- python38Packages.slackclient
- python38Packages.sopel
- python38Packages.tensorboardx
- python38Packages.waterfurnace
- python38Packages.websocket_client
- python39Packages.aioambient
- python39Packages.celery
- python39Packages.devolo-home-control-api
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.docker
- python39Packages.docker-py
- python39Packages.dockerspawner
- python39Packages.flask-socketio
- python39Packages.jellyfin-apiclient-python
- python39Packages.jupyter-repo2docker
- python39Packages.kubernetes
- python39Packages.ledgerblue
- python39Packages.libsoundtouch
- python39Packages.moto
- python39Packages.praw
- python39Packages.pushbullet
- python39Packages.python-engineio
- python39Packages.python-engineio_3
- python39Packages.python-socketio
- python39Packages.python-socketio_4
- python39Packages.samsungctl
- python39Packages.samsungtvws
- python39Packages.slack-sdk
- python39Packages.slackclient
- python39Packages.sopel
- python39Packages.tensorboardx
- python39Packages.waterfurnace
- python39Packages.websocket_client
- sourcehut.buildsrht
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
- ulauncher
- weechatScripts.wee-slack
- zeronet

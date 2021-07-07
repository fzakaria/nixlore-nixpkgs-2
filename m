From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-jose: 3.2.0 -> 3.3.0
Date: Wed, 07 Jul 2021 00:32:20 +0000
Message-ID: <129373.c875174948@nixpkgs.nixlore.dev>
In-Reply-To: <129373@nixpkgs.nixlore.dev>
References: <129373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129373#issuecomment-875174948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 129373` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python38Packages.flower
- python39Packages.flower

  13 packages failed to build and already failed to build on hydra master:

- buildbot: plain log <https://termbin.com/rcqs>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/43c2532def9c24208664ca2ea9b7f259/raw/index.html>
- buildbot-full: log was empty
- buildbot-ui: log was empty
- dyndnsc: log was empty
- python38Packages.dependency-injector: log was empty
- python38Packages.fastapi: log was empty
- python38Packages.json-logging: log was empty
- python39Packages.buildbot: log was empty
- python39Packages.buildbot-full: log was empty
- python39Packages.buildbot-ui: log was empty
- python39Packages.dependency-injector: log was empty
- python39Packages.fastapi: log was empty
- python39Packages.json-logging: log was empty

  3 packages failed to build and are new build failures:

- (python38Packages.buildbot): log was empty
- (python38Packages.buildbot-full): log was empty
- (python38Packages.buildbot-ui): log was empty

31 packages built:

- home-assistant
- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.hass-nabucasa
- python38Packages.moto
- python38Packages.pycognito
- python38Packages.python-jose
- python38Packages.tensorboardx
- python38Packages.warrant
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.hass-nabucasa
- python39Packages.moto
- python39Packages.pycognito
- python39Packages.python-jose
- python39Packages.tensorboardx
- python39Packages.warrant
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
- tts

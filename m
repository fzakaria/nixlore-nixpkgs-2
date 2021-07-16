From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.docker: 4.4.4 -> 5.0.0, docker-compose: 1.28.6 -> 1.29.2
Date: Fri, 16 Jul 2021 00:34:16 +0000
Message-ID: <130322.c881094103@nixpkgs.nixlore.dev>
In-Reply-To: <130322@nixpkgs.nixlore.dev>
References: <130322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130322#issuecomment-881094103
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130322` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- mlflow-server
- python38Packages.flower
- python38Packages.mlflow
- python39Packages.flower
- python39Packages.mlflow

  7 packages failed to build:

- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- python38Packages.dockerspawner
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui

  33 packages built:

- arion
- aws-sam-cli
- docker-compose (docker_compose)
- fdroidserver
- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.docker
- python38Packages.jupyter-repo2docker
- python38Packages.moto
- python38Packages.tensorboardx
- python38Packages.tern
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.docker
- python39Packages.dockerspawner
- python39Packages.jupyter-repo2docker
- python39Packages.moto
- python39Packages.tensorboardx
- python39Packages.tern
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

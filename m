From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.Pyro4: 4.80 -> 4.81
Date: Thu, 23 Sep 2021 04:34:13 +0000
Message-ID: <139081.c925501559@nixpkgs.nixlore.dev>
In-Reply-To: <139081@nixpkgs.nixlore.dev>
References: <139081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139081#issuecomment-925501559
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139081` at 54ec2f88 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages built successfully:

- python38Packages.Pyro4
- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.flower
- python38Packages.kombu
- python39Packages.Pyro4
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.flower
- python39Packages.kombu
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

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/pyro4/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
--------

Result of `nixpkgs-review pr 139081` at 54ec2f88 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages built successfully:

- python38Packages.Pyro4
- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.flower
- python38Packages.kombu
- python39Packages.Pyro4
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.flower
- python39Packages.kombu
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

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/pyro4/default.nix:4:3:
```
  |
4 | , python
  |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.celery: 5.1.1 -> 5.1.2
Date: Sat, 14 Aug 2021 08:08:58 +0000
Message-ID: <133791.c898863185@nixpkgs.nixlore.dev>
In-Reply-To: <133791@nixpkgs.nixlore.dev>
References: <133791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133791#issuecomment-898863185
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133791` at 9506c958 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built successfully:

- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.flower
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.flower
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

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/celery/default.nix:45:5:
```
   |
45 |     maintainers = [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 133791` at 9506c958 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built successfully:

- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.flower
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.flower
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

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/celery/default.nix:45:5:
```
   |
45 |     maintainers = [ ];
   |     ^
```

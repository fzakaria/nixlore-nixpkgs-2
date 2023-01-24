From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.Pyro4: disable on Python >= 3.11
Date: Tue, 24 Jan 2023 16:55:44 +0000
Message-ID: <212433.c1402271701@nixpkgs.nixlore.dev>
In-Reply-To: <212433@nixpkgs.nixlore.dev>
References: <212433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212433#issuecomment-1402271701
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 212433` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- dvc
- dvc-with-remotes
- python311Packages.maestral

  28 packages built:

- baserow
- maestral (python310Packages.maestral)
- maestral-gui
- paperless-ngx
- python310Packages.Pyro4
- python310Packages.Pyro5
- python310Packages.celery
- python310Packages.celery-redbeat
- python310Packages.django-celery-beat
- python310Packages.django-celery-email
- python310Packages.django-celery-results
- python310Packages.django-health-check
- python310Packages.django-raster
- python310Packages.djmail
- python310Packages.dvc-task
- python310Packages.flower
- python310Packages.kombu
- python311Packages.Pyro5
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht

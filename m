From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.celery: 4.4.4 -> 4.4.6
Date: Thu, 16 Jul 2020 00:42:08 +0000
Message-ID: <93180.r449433456@nixpkgs.nixlore.dev>
In-Reply-To: <93180@nixpkgs.nixlore.dev>
References: <93180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93180#pullrequestreview-449433456
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/93180
2 packages failed to build:
python37Packages.flower python38Packages.flower

21 packages built:
cura gns3-gui gns3-server octoprint python37Packages.celery python37Packages.django-raster python37Packages.djmail python37Packages.sentry-sdk python38Packages.celery python38Packages.django-raster python38Packages.djmail python38Packages.sentry-sdk sourcehut.buildsrht sourcehut.dispatchsrht sourcehut.gitsrht sourcehut.hgsrht sourcehut.listssrht sourcehut.mansrht sourcehut.metasrht sourcehut.pastesrht sourcehut.todosrht
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

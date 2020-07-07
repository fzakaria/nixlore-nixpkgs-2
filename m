From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.sqlalchemy-utils: 0.36.5 -> 0.36.6
Date: Tue, 07 Jul 2020 00:38:54 +0000
Message-ID: <92533.r443488540@nixpkgs.nixlore.dev>
In-Reply-To: <92533@nixpkgs.nixlore.dev>
References: <92533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92533#pullrequestreview-443488540
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/92533
5 packages failed to build:
python27Packages.sqlalchemy-continuum python37Packages.ihatemoney python37Packages.sqlalchemy-continuum python38Packages.ihatemoney python38Packages.sqlalchemy-continuum

22 packages built:
apache-airflow buku python27Packages.flask-admin python27Packages.sqlalchemy-i18n python27Packages.sqlalchemy-utils python37Packages.flask-admin python37Packages.flask-appbuilder python37Packages.sqlalchemy-i18n python37Packages.sqlalchemy-utils python38Packages.flask-admin python38Packages.flask-appbuilder python38Packages.sqlalchemy-i18n python38Packages.sqlalchemy-utils sourcehut.buildsrht sourcehut.dispatchsrht sourcehut.gitsrht sourcehut.hgsrht sourcehut.listssrht sourcehut.mansrht sourcehut.metasrht sourcehut.pastesrht sourcehut.todosrht
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

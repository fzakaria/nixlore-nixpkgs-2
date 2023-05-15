From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pg8000: 1.29.4 -> 1.29.5
Date: Mon, 15 May 2023 09:53:27 +0000
Message-ID: <232013.c1547539979@nixpkgs.nixlore.dev>
In-Reply-To: <232013@nixpkgs.nixlore.dev>
References: <232013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232013#issuecomment-1547539979
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 232013` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- apache-airflow (python310Packages.apache-airflow)
- apache-airflow.dist (python310Packages.apache-airflow.dist)
- python310Packages.flask-appbuilder
- python310Packages.flask-appbuilder.dist
- python310Packages.sqlalchemy-continuum
- python310Packages.sqlalchemy-continuum.dist
- python311Packages.apache-airflow
- python311Packages.apache-airflow.dist
- python311Packages.flask-appbuilder
- python311Packages.flask-appbuilder.dist
- python311Packages.sqlalchemy-continuum
- python311Packages.sqlalchemy-continuum.dist

  58 packages built:

- datadog-agent
- datadog-process-agent
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python310Packages.awswrangler
- python310Packages.awswrangler.dist
- python310Packages.flask-admin
- python310Packages.flask-admin.dist
- python310Packages.flask-security-too
- python310Packages.flask-security-too.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.manifest-ml
- python310Packages.manifest-ml.dist
- python310Packages.pg8000
- python310Packages.pg8000.dist
- python310Packages.sqlalchemy-i18n
- python310Packages.sqlalchemy-i18n.dist
- python310Packages.sqlalchemy-utils
- python310Packages.sqlalchemy-utils.dist
- python310Packages.testing-postgresql
- python310Packages.testing-postgresql.dist
- python311Packages.awswrangler
- python311Packages.awswrangler.dist
- python311Packages.flask-admin
- python311Packages.flask-admin.dist
- python311Packages.pg8000
- python311Packages.pg8000.dist
- python311Packages.sqlalchemy-i18n
- python311Packages.sqlalchemy-i18n.dist
- python311Packages.sqlalchemy-utils
- python311Packages.sqlalchemy-utils.dist
- python311Packages.testing-postgresql
- python311Packages.testing-postgresql.dist
- sourcehut.buildsrht
- sourcehut.buildsrht.dist
- sourcehut.coresrht
- sourcehut.coresrht.dist
- sourcehut.gitsrht
- sourcehut.gitsrht.dist
- sourcehut.hgsrht
- sourcehut.hgsrht.dist
- sourcehut.hubsrht
- sourcehut.hubsrht.dist
- sourcehut.listssrht
- sourcehut.listssrht.dist
- sourcehut.mansrht
- sourcehut.mansrht.dist
- sourcehut.metasrht
- sourcehut.metasrht.dist
- sourcehut.pastesrht
- sourcehut.pastesrht.dist
- sourcehut.todosrht
- sourcehut.todosrht.dist
- sqlite3-to-mysql
- sqlite3-to-mysql.dist

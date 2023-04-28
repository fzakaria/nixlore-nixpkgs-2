From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.phonenumbers: 8.13.8 -> 8.13.11
Date: Fri, 28 Apr 2023 14:25:15 +0000
Message-ID: <228701.c1527651531@nixpkgs.nixlore.dev>
In-Reply-To: <228701@nixpkgs.nixlore.dev>
References: <228701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228701#issuecomment-1527651531
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 228701` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- apache-airflow (python310Packages.apache-airflow)
- apache-airflow.dist (python310Packages.apache-airflow.dist)
- dvc
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist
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

  72 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse.dist
- mautrix-signal
- mautrix-signal.dist
- mautrix-telegram
- mautrix-telegram.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python310Packages.django-payments
- python310Packages.django-payments.dist
- python310Packages.django-phonenumber-field
- python310Packages.django-phonenumber-field.dist
- python310Packages.django-two-factor-auth
- python310Packages.django-two-factor-auth.dist
- python310Packages.flask-admin
- python310Packages.flask-admin.dist
- python310Packages.flask-security-too
- python310Packages.flask-security-too.dist
- python310Packages.phonenumbers
- python310Packages.phonenumbers.dist
- python310Packages.python-benedict
- python310Packages.python-benedict.dist
- python310Packages.sqlalchemy-i18n
- python310Packages.sqlalchemy-i18n.dist
- python310Packages.sqlalchemy-utils
- python310Packages.sqlalchemy-utils.dist
- python311Packages.django-payments
- python311Packages.django-payments.dist
- python311Packages.django-phonenumber-field
- python311Packages.django-phonenumber-field.dist
- python311Packages.django-two-factor-auth
- python311Packages.django-two-factor-auth.dist
- python311Packages.flask-admin
- python311Packages.flask-admin.dist
- python311Packages.phonenumbers
- python311Packages.phonenumbers.dist
- python311Packages.python-benedict
- python311Packages.python-benedict.dist
- python311Packages.sqlalchemy-i18n
- python311Packages.sqlalchemy-i18n.dist
- python311Packages.sqlalchemy-utils
- python311Packages.sqlalchemy-utils.dist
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

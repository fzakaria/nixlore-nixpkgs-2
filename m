From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.importlib-resources: 5.2.2 -> 5.4.0
Date: Sun, 31 Oct 2021 21:37:35 +0000
Message-ID: <143909.c955795925@nixpkgs.nixlore.dev>
In-Reply-To: <143909@nixpkgs.nixlore.dev>
References: <143909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143909#issuecomment-955795925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 143909` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python38Packages.mlflow
- python38Packages.optuna

  8 packages failed to build and already failed to build on hydra master:

- mailman: log was empty
- paperless-ng: log was empty
- python38Packages.mailman: log was empty
- python38Packages.mailman-hyperkitty: log was empty
- python38Packages.mayavi: log was empty
- python39Packages.mailman: log was empty
- python39Packages.mailman-hyperkitty: log was empty
- python39Packages.mayavi: log was empty

  1 package failed to build and are new build failure:

- python38Packages.hydra: log was empty

40 packages built:

- apache-airflow (python39Packages.apache-airflow)
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- mycli
- ocrmypdf (python39Packages.ocrmypdf)
- python38Packages.alembic
- python38Packages.apache-airflow
- python38Packages.apptools
- python38Packages.asdf
- python38Packages.batchspawner
- python38Packages.bedup
- python38Packages.desktop-notifier
- python38Packages.dockerspawner
- python38Packages.flask_migrate
- python38Packages.glasgow
- python38Packages.ihatemoney
- python38Packages.importlib-resources
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.maestral
- python38Packages.nmigen
- python38Packages.nmigen-boards
- python38Packages.nmigen-soc
- python38Packages.oauthenticator
- python38Packages.ocrmypdf
- python38Packages.oslo-db
- python38Packages.pyface
- python38Packages.pysaml2
- python38Packages.scikit-hep-testdata
- python38Packages.subunit2sql
- python38Packages.sunpy
- python38Packages.traitsui
- python38Packages.uproot
- python39Packages.apptools
- python39Packages.importlib-resources
- python39Packages.pyface
- python39Packages.pysaml2
- python39Packages.traitsui

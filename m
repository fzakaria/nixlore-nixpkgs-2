From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.apache-airflow: adjust inputs and substituteInPlace
Date: Wed, 12 Jan 2022 15:08:52 +0000
Message-ID: <154769.c1011141740@nixpkgs.nixlore.dev>
In-Reply-To: <154769@nixpkgs.nixlore.dev>
References: <154769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154769#issuecomment-1011141740
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 154769` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.sqlalchemy-continuum
- python39Packages.sqlalchemy-continuum

  6 packages failed to build:

- calibre-web
- home-assistant
- python310Packages.ansible-kernel
- python310Packages.django-rq
- python310Packages.sentry-sdk
- python310Packages.wandb

  38 packages built:

- alerta-server
- apache-airflow (python39Packages.apache-airflow)
- archivy
- cura
- evdevremapkeys
- flexget
- gns3-gui
- gns3-server
- keepkey_agent (python39Packages.keepkey_agent)
- ledger_agent (python39Packages.ledger_agent)
- luigi
- moodle-dl
- moz-phab
- octoprint
- onlykey-agent
- powerdns-admin
- python310Packages.ansible-runner
- python310Packages.apache-airflow
- python310Packages.flask-appbuilder
- python310Packages.flask_login
- python310Packages.keepkey_agent
- python310Packages.ledger_agent
- python310Packages.libagent
- python310Packages.python-daemon
- python310Packages.salmon-mail
- python310Packages.trezor_agent
- python39Packages.ansible-kernel
- python39Packages.ansible-runner
- python39Packages.django-rq
- python39Packages.flask-appbuilder
- python39Packages.flask_login
- python39Packages.libagent
- python39Packages.python-daemon
- python39Packages.salmon-mail
- python39Packages.sentry-sdk
- trezor_agent (python39Packages.trezor_agent)
- python39Packages.wandb
- tribler

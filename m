From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.trytond: 6.2.6 -> 6.4.0
Date: Sun, 08 May 2022 23:21:29 +0000
Message-ID: <171354.c1120506324@nixpkgs.nixlore.dev>
In-Reply-To: <171354@nixpkgs.nixlore.dev>
References: <171354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171354#issuecomment-1120506324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 171354` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build and already failed to build on hydra master:

- napalm: log was empty
- odoo: log was empty
- privacyidea: log was empty
- python310Packages.ldaptor: log was empty
- python310Packages.mailman: log was empty
- python310Packages.mailman-hyperkitty: log was empty
- python310Packages.napalm: log was empty
- python310Packages.napalm-hp-procurve: log was empty
- python310Packages.privacyidea-ldap-proxy: log was empty
- python39Packages.ldaptor: log was empty
- python39Packages.napalm: log was empty
- python39Packages.napalm-hp-procurve: log was empty
- python39Packages.privacyidea-ldap-proxy: log was empty
- zeroc-ice-cpp11: log was empty

97 packages built:

- alerta-server
- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- buildbot-worker (python39Packages.buildbot-worker)
- cura
- datadog-agent
- datadog-process-agent
- devpi-client
- devpi-server
- dyndnsc
- etebase-server (python39Packages.etebase-server)
- etesync-dav
- gnome-keysign
- gns3-gui
- gns3-server
- grab-site
- home-assistant-component-tests.roomba
- home-assistant-component-tests.sentry
- magic-wormhole (python39Packages.magic-wormhole)
- mailman
- mitmproxy (python39Packages.mitmproxy)
- moodle-dl
- moz-phab
- murmur
- netbox
- octoprint
- openai (python39Packages.openai)
- paperless-ngx
- pgadmin4
- python310Packages.amqtt
- python310Packages.autobahn
- python310Packages.buildbot
- python310Packages.buildbot-full
- python310Packages.buildbot-ui
- python310Packages.buildbot-worker
- python310Packages.channels
- python310Packages.channels-redis
- python310Packages.ciscoconfparse
- python310Packages.daphne
- python310Packages.dependency-injector
- python310Packages.etebase-server
- python310Packages.fastapi
- python310Packages.flask-security-too
- python310Packages.labgrid
- python310Packages.magic-wormhole
- python310Packages.magic-wormhole-mailbox-server
- python310Packages.mitmproxy
- python310Packages.ormar
- python310Packages.passlib
- python310Packages.pg8000
- python310Packages.pypiserver
- python310Packages.relatorio
- python310Packages.roombapy
- python310Packages.slowapi
- python310Packages.testing-postgresql
- python310Packages.trytond
- python310Packages.volvooncall
- python39Packages.amqtt
- python39Packages.autobahn
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.ciscoconfparse
- python39Packages.daphne
- python39Packages.dependency-injector
- python39Packages.django-rq
- python39Packages.fastapi
- python39Packages.flask-security-too
- python39Packages.json-logging
- python39Packages.labgrid
- python39Packages.magic-wormhole-mailbox-server
- python39Packages.mailman
- python39Packages.mailman-hyperkitty
- python39Packages.ormar
- python39Packages.passlib
- python39Packages.pg8000
- python39Packages.pypiserver
- python39Packages.relatorio
- python39Packages.roombapy
- python39Packages.sentry-sdk
- python39Packages.slowapi
- python39Packages.spacy
- python39Packages.spacy-loggers
- python39Packages.spacy-transformers
- python39Packages.testing-postgresql
- python39Packages.textacy
- trytond (python39Packages.trytond)
- python39Packages.volvooncall
- python39Packages.wandb
- radicale (radicale3)
- radicale2
- skytemple
- soco-cli
- tahoe-lafs
- theharvester
- tribler
- zeroc-ice

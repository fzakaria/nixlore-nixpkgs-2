From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.cached-property: fix build for Python 3.11
Date: Sat, 21 Jan 2023 19:35:39 +0000
Message-ID: <211949.c1399318328@nixpkgs.nixlore.dev>
In-Reply-To: <211949@nixpkgs.nixlore.dev>
References: <211949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211949#issuecomment-1399318328
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211949` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- lexicon
- odoo

  33 packages failed to build:

- apache-airflow (python310Packages.apache-airflow)
- buildbot (python310Packages.buildbot)
- buildbot-full (python310Packages.buildbot-full)
- buildbot-ui (python310Packages.buildbot-ui)
- checkov
- dvc
- dvc-with-remotes
- localstack (python310Packages.localstack)
- python310Packages.aiohttp-apispec
- python310Packages.flask-appbuilder
- python310Packages.sunpy
- python311Packages.aiohttp-apispec
- python311Packages.apache-airflow
- python311Packages.autobahn
- python311Packages.buildbot
- python311Packages.buildbot-full
- python311Packages.buildbot-ui
- python311Packages.buildbot-worker
- python311Packages.channels
- python311Packages.channels-redis
- python311Packages.cloudsplaining
- python311Packages.daphne
- python311Packages.flask-appbuilder
- python311Packages.genanki
- python311Packages.labgrid
- python311Packages.localstack
- python311Packages.magic-wormhole
- python311Packages.magic-wormhole-mailbox-server
- python311Packages.magic-wormhole-transit-relay
- python311Packages.py-ecc
- python311Packages.py-eth-sig-utils
- python311Packages.scmrepo
- tribler

  66 packages built:

- apkg
- arion
- awsebcli
- baserow
- buildbot-worker (python310Packages.buildbot-worker)
- docker-compose_1
- git-annex-metadata-gui
- gitfs
- gitless
- gixy
- gnome-keysign
- grab-site
- home-assistant-component-tests.asuswrt
- home-assistant-component-tests.onvif
- home-assistant-component-tests.totalconnect
- magic-wormhole (python310Packages.magic-wormhole)
- markdown-anki-decks
- mercurialFull
- paperless-ngx
- powerline (python310Packages.powerline)
- python310Packages.aioasuswrt
- python310Packages.apispec
- python310Packages.asyncssh
- python310Packages.autobahn
- python310Packages.cached-property
- python310Packages.channels
- python310Packages.channels-redis
- python310Packages.cloudsplaining
- python310Packages.daphne
- python310Packages.devito
- python310Packages.exchangelib
- python310Packages.genanki
- python310Packages.git-annex-adapter
- python310Packages.labgrid
- python310Packages.magic-wormhole-mailbox-server
- python310Packages.magic-wormhole-transit-relay
- python310Packages.onvif-zeep-async
- python310Packages.py-ecc
- python310Packages.py-eth-sig-utils
- python310Packages.pygit2
- python310Packages.python-pkcs11
- python310Packages.pythonfinder
- python310Packages.scmrepo
- python310Packages.simple-salesforce
- python310Packages.softlayer
- python310Packages.total-connect-client
- python310Packages.zeep
- python311Packages.aioasuswrt
- python311Packages.apispec
- python311Packages.asyncssh
- python311Packages.cached-property
- python311Packages.exchangelib
- python311Packages.git-annex-adapter
- python311Packages.onvif-zeep-async
- python311Packages.pygit2
- python311Packages.python-pkcs11
- python311Packages.pythonfinder
- python311Packages.simple-salesforce
- python311Packages.softlayer
- python311Packages.total-connect-client
- python311Packages.zeep
- sourcehut.gitsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sqlfluff
- tahoe-lafs

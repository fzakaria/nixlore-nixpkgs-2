From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eventlet: switch to pytestCheckHook
Date: Thu, 13 Jan 2022 15:34:01 +0000
Message-ID: <154897.c1012248355@nixpkgs.nixlore.dev>
In-Reply-To: <154897@nixpkgs.nixlore.dev>
References: <154897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154897#issuecomment-1012248355
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 154897` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.zake
- python39Packages.zake

  12 packages failed to build:

- home-assistant
- python310Packages.cassandra-driver
- python310Packages.osc-lib
- python310Packages.oslo-db
- python310Packages.python-heatclient
- python310Packages.python-ironicclient
- python310Packages.python-manilaclient
- python310Packages.python-openstackclient
- python310Packages.subunit2sql
- python310Packages.swift
- python310Packages.tempest
- python39Packages.tempest

  50 packages built:

- appdaemon
- gdbgui
- onionshare
- onionshare-gui
- openstackclient (python39Packages.python-openstackclient)
- swiftclient (python-swiftclient)
- python310Packages.aioambient
- python310Packages.eventlet
- python310Packages.flask-socketio
- python310Packages.kazoo
- python310Packages.keystoneauth1
- python310Packages.openstacksdk
- python310Packages.oslo-concurrency
- python310Packages.oslo-log
- python310Packages.oslo-serialization
- python310Packages.oslo-utils
- python310Packages.python-cinderclient
- python310Packages.python-engineio
- python310Packages.python-glanceclient
- python310Packages.python-keystoneclient
- python310Packages.python-novaclient
- python310Packages.python-socketio
- python310Packages.python-swiftclient
- python310Packages.tago
- python39Packages.aioambient
- python39Packages.cassandra-driver
- python39Packages.eventlet
- python39Packages.flask-socketio
- python39Packages.kazoo
- python39Packages.keystoneauth1
- python39Packages.openstacksdk
- python39Packages.osc-lib
- python39Packages.oslo-concurrency
- python39Packages.oslo-db
- python39Packages.oslo-log
- python39Packages.oslo-serialization
- python39Packages.oslo-utils
- python39Packages.python-cinderclient
- python39Packages.python-engineio
- python39Packages.python-glanceclient
- python39Packages.python-heatclient
- python39Packages.python-ironicclient
- python39Packages.python-keystoneclient
- python39Packages.python-manilaclient
- python39Packages.python-novaclient
- python39Packages.python-socketio
- python39Packages.subunit2sql
- python39Packages.swift
- python39Packages.tago
- zk-shell

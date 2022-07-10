From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] python3Packages.cmd2: don't require vim for tests
Date: Sun, 10 Jul 2022 11:01:54 +0000
Message-ID: <180956.c1179705843@nixpkgs.nixlore.dev>
In-Reply-To: <180956@nixpkgs.nixlore.dev>
References: <180956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180956#issuecomment-1179705843
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 180956` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.optuna
- python39Packages.optuna

  62 packages built:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- expliot
- faraday-cli
- libceph
- openstackclient (python39Packages.python-openstackclient)
- python310Packages.angrcli
- python310Packages.cliff
- python310Packages.cmd2
- python310Packages.hacking
- python310Packages.keystoneauth1
- python310Packages.openstacksdk
- python310Packages.osc-lib
- python310Packages.oslo-concurrency
- python310Packages.oslo-config
- python310Packages.oslo-context
- python310Packages.oslo-db
- python310Packages.oslo-i18n
- python310Packages.oslo-log
- python310Packages.oslo-serialization
- python310Packages.oslo-utils
- python310Packages.python-cinderclient
- python310Packages.python-glanceclient
- python310Packages.python-heatclient
- python310Packages.python-ironicclient
- python310Packages.python-keystoneclient
- python310Packages.python-manilaclient
- python310Packages.python-novaclient
- python310Packages.python-openstackclient
- python310Packages.python-swiftclient
- python310Packages.stestr
- python310Packages.subunit2sql
- python310Packages.tempest
- python39Packages.angrcli
- python39Packages.cliff
- python39Packages.cmd2
- python39Packages.hacking
- python39Packages.keystoneauth1
- python39Packages.openstacksdk
- python39Packages.osc-lib
- python39Packages.oslo-concurrency
- python39Packages.oslo-config
- python39Packages.oslo-context
- python39Packages.oslo-db
- python39Packages.oslo-i18n
- python39Packages.oslo-log
- python39Packages.oslo-serialization
- python39Packages.oslo-utils
- python39Packages.python-cinderclient
- python39Packages.python-glanceclient
- python39Packages.python-heatclient
- python39Packages.python-ironicclient
- python39Packages.python-keystoneclient
- python39Packages.python-manilaclient
- python39Packages.python-novaclient
- swiftclient (python39Packages.python-swiftclient)
- python39Packages.stestr
- python39Packages.subunit2sql
- python39Packages.tempest
- qemu_full
- sambaFull (samba4Full)

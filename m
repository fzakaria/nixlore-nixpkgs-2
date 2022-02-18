From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.oslo-config: 8.7.1 -> 8.8.0
Date: Fri, 18 Feb 2022 23:45:56 +0000
Message-ID: <160788.c1045365720@nixpkgs.nixlore.dev>
In-Reply-To: <160788@nixpkgs.nixlore.dev>
References: <160788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160788#issuecomment-1045365720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 160788` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages failed to build and already failed to build on hydra master:

- python310Packages.keystoneauth1: log was empty
- python310Packages.openstacksdk: log was empty
- python310Packages.osc-lib: log was empty
- python310Packages.oslo-concurrency: log was empty
- python310Packages.oslo-config: log was empty
- python310Packages.oslo-db: log was empty
- python310Packages.oslo-log: log was empty
- python310Packages.python-cinderclient: log was empty
- python310Packages.python-glanceclient: log was empty
- python310Packages.python-heatclient: log was empty
- python310Packages.python-ironicclient: log was empty
- python310Packages.python-keystoneclient: log was empty
- python310Packages.python-manilaclient: log was empty
- python310Packages.python-novaclient: log was empty
- python310Packages.python-openstackclient: log was empty
- python310Packages.python-swiftclient: log was empty
- python310Packages.subunit2sql: log was empty
- python310Packages.tempest: log was empty
- python39Packages.python-glanceclient: log was empty

17 packages built:

- openstackclient (python39Packages.python-openstackclient)
- python39Packages.keystoneauth1
- python39Packages.openstacksdk
- python39Packages.osc-lib
- python39Packages.oslo-concurrency
- python39Packages.oslo-config
- python39Packages.oslo-db
- python39Packages.oslo-log
- python39Packages.python-cinderclient
- python39Packages.python-heatclient
- python39Packages.python-ironicclient
- python39Packages.python-keystoneclient
- python39Packages.python-manilaclient
- python39Packages.python-novaclient
- swiftclient (python39Packages.python-swiftclient)
- python39Packages.subunit2sql
- python39Packages.tempest

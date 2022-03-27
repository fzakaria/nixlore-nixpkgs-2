From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.openstackdocstheme: 2.3.1 -> 2.4.0
Date: Sun, 27 Mar 2022 21:51:47 +0000
Message-ID: <165989.c1080026203@nixpkgs.nixlore.dev>
In-Reply-To: <165989@nixpkgs.nixlore.dev>
References: <165989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165989#issuecomment-1080026203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 165989` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- python39Packages.optuna

  5 packages failed to build and already failed to build on hydra master:

- python310Packages.osc-lib: plain log <https://termbin.com/tlq6>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/07dc3bdddaca5bfc9884859b990248b2/raw/index.html>
- python310Packages.python-heatclient: log was empty
- python310Packages.python-ironicclient: log was empty
- python310Packages.python-manilaclient: log was empty
- python310Packages.python-openstackclient: log was empty

47 packages built:

- openstackclient (python39Packages.python-openstackclient)
- python310Packages.cliff
- python310Packages.hacking
- python310Packages.keystoneauth1
- python310Packages.openstackdocstheme
- python310Packages.openstacksdk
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
- python310Packages.python-keystoneclient
- python310Packages.python-novaclient
- python310Packages.python-swiftclient
- python310Packages.stestr
- python310Packages.subunit2sql
- python310Packages.tempest
- python39Packages.cliff
- python39Packages.hacking
- python39Packages.keystoneauth1
- python39Packages.openstackdocstheme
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

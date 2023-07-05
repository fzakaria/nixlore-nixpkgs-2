From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.cliff: 4.2.0 -> 4.3.0
Date: Wed, 05 Jul 2023 09:07:57 +0000
Message-ID: <241637.c1621342357@nixpkgs.nixlore.dev>
In-Reply-To: <241637@nixpkgs.nixlore.dev>
References: <241637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241637#issuecomment-1621342357
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 241637` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- python310Packages.optuna
- python310Packages.optuna.dist
- python310Packages.oslo-db
- python310Packages.oslo-db.dist
- python310Packages.subunit2sql
- python310Packages.subunit2sql.dist
- python311Packages.oslo-db
- python311Packages.oslo-db.dist
- python311Packages.subunit2sql
- python311Packages.subunit2sql.dist

  6 packages failed to build:

- python311Packages.oslo-log
- python311Packages.oslo-log.dist
- python311Packages.python-manilaclient
- python311Packages.python-manilaclient.dist
- python311Packages.tempest
- python311Packages.tempest.dist

  94 packages built:

- glanceclient (python310Packages.python-glanceclient)
- glanceclient.dist (python310Packages.python-glanceclient.dist)
- heatclient (python310Packages.python-heatclient)
- heatclient.dist (python310Packages.python-heatclient.dist)
- ironicclient (python310Packages.python-ironicclient)
- ironicclient.dist (python310Packages.python-ironicclient.dist)
- jenkins-job-builder (python310Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python310Packages.jenkins-job-builder.dist)
- manilaclient (python310Packages.python-manilaclient)
- manilaclient.dist (python310Packages.python-manilaclient.dist)
- openstackclient (python310Packages.python-openstackclient)
- openstackclient.dist (python310Packages.python-openstackclient.dist)
- python310Packages.cliff
- python310Packages.cliff.dist
- python310Packages.hacking
- python310Packages.hacking.dist
- python310Packages.keystoneauth1
- python310Packages.keystoneauth1.dist
- python310Packages.openstacksdk
- python310Packages.openstacksdk.dist
- python310Packages.osc-lib
- python310Packages.osc-lib.dist
- python310Packages.oslo-concurrency
- python310Packages.oslo-concurrency.dist
- python310Packages.oslo-config
- python310Packages.oslo-config.dist
- python310Packages.oslo-context
- python310Packages.oslo-context.dist
- python310Packages.oslo-i18n
- python310Packages.oslo-i18n.dist
- python310Packages.oslo-log
- python310Packages.oslo-log.dist
- python310Packages.oslo-serialization
- python310Packages.oslo-serialization.dist
- python310Packages.oslo-utils
- python310Packages.oslo-utils.dist
- python310Packages.python-cinderclient
- python310Packages.python-cinderclient.dist
- python310Packages.python-jenkins
- python310Packages.python-jenkins.dist
- python310Packages.python-keystoneclient
- python310Packages.python-keystoneclient.dist
- python310Packages.python-novaclient
- python310Packages.python-novaclient.dist
- swiftclient (python310Packages.python-swiftclient)
- swiftclient.dist (python310Packages.python-swiftclient.dist)
- python310Packages.stestr
- python310Packages.stestr.dist
- python310Packages.tempest
- python310Packages.tempest.dist
- python311Packages.cliff
- python311Packages.cliff.dist
- python311Packages.hacking
- python311Packages.hacking.dist
- python311Packages.jenkins-job-builder
- python311Packages.jenkins-job-builder.dist
- python311Packages.keystoneauth1
- python311Packages.keystoneauth1.dist
- python311Packages.openstacksdk
- python311Packages.openstacksdk.dist
- python311Packages.osc-lib
- python311Packages.osc-lib.dist
- python311Packages.oslo-concurrency
- python311Packages.oslo-concurrency.dist
- python311Packages.oslo-config
- python311Packages.oslo-config.dist
- python311Packages.oslo-context
- python311Packages.oslo-context.dist
- python311Packages.oslo-i18n
- python311Packages.oslo-i18n.dist
- python311Packages.oslo-serialization
- python311Packages.oslo-serialization.dist
- python311Packages.oslo-utils
- python311Packages.oslo-utils.dist
- python311Packages.python-cinderclient
- python311Packages.python-cinderclient.dist
- python311Packages.python-glanceclient
- python311Packages.python-glanceclient.dist
- python311Packages.python-heatclient
- python311Packages.python-heatclient.dist
- python311Packages.python-ironicclient
- python311Packages.python-ironicclient.dist
- python311Packages.python-jenkins
- python311Packages.python-jenkins.dist
- python311Packages.python-keystoneclient
- python311Packages.python-keystoneclient.dist
- python311Packages.python-novaclient
- python311Packages.python-novaclient.dist
- python311Packages.python-openstackclient
- python311Packages.python-openstackclient.dist
- python311Packages.python-swiftclient
- python311Packages.python-swiftclient.dist
- python311Packages.stestr
- python311Packages.stestr.dist

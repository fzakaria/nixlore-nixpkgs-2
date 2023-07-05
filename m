From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.stevedore: 5.0.0 -> 5.1.0
Date: Wed, 05 Jul 2023 13:17:15 +0000
Message-ID: <232034.c1621739792@nixpkgs.nixlore.dev>
In-Reply-To: <232034@nixpkgs.nixlore.dev>
References: <232034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232034#issuecomment-1621739792
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 232034` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  38 packages marked as broken and skipped:

- python310Packages.optuna
- python310Packages.optuna.dist
- python310Packages.oslo-db
- python310Packages.oslo-db.dist
- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-aer.dist
- python310Packages.qiskit-finance
- python310Packages.qiskit-finance.dist
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ibmq-provider.dist
- python310Packages.qiskit-ignis
- python310Packages.qiskit-ignis.dist
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-machine-learning.dist
- python310Packages.qiskit-nature
- python310Packages.qiskit-nature.dist
- python310Packages.qiskit-optimization
- python310Packages.qiskit-optimization.dist
- python310Packages.qiskit-terra
- python310Packages.qiskit-terra.dist
- python310Packages.qiskit.dist
- python310Packages.subunit2sql
- python310Packages.subunit2sql.dist
- python311Packages.qiskit-aer
- python311Packages.qiskit-aer.dist
- python311Packages.qiskit-finance
- python311Packages.qiskit-finance.dist
- python311Packages.qiskit-ibmq-provider
- python311Packages.qiskit-ibmq-provider.dist
- python311Packages.qiskit-ignis
- python311Packages.qiskit-ignis.dist
- python311Packages.qiskit-nature
- python311Packages.qiskit-nature.dist
- python311Packages.qiskit-optimization
- python311Packages.qiskit-optimization.dist
- python311Packages.qiskit-terra
- python311Packages.qiskit-terra.dist

  6 packages failed to build:

- python311Packages.oslo-log
- python311Packages.oslo-log.dist
- python311Packages.python-manilaclient
- python311Packages.python-manilaclient.dist
- python311Packages.tempest
- python311Packages.tempest.dist

  151 packages built:

- bandit (python310Packages.bandit)
- bandit.dist (python310Packages.bandit.dist)
- glanceclient (python310Packages.python-glanceclient)
- glanceclient.dist (python310Packages.python-glanceclient.dist)
- heatclient (python310Packages.python-heatclient)
- heatclient.dist (python310Packages.python-heatclient.dist)
- home-assistant-component-tests.nx584
- ironicclient (python310Packages.python-ironicclient)
- ironicclient.dist (python310Packages.python-ironicclient.dist)
- jenkins-job-builder (python310Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python310Packages.jenkins-job-builder.dist)
- localstack (python310Packages.localstack)
- localstack.dist (python310Packages.localstack.dist)
- manilaclient (python310Packages.python-manilaclient)
- manilaclient.dist (python310Packages.python-manilaclient.dist)
- nox
- nox.dist
- openstackclient (python310Packages.python-openstackclient)
- openstackclient.dist (python310Packages.python-openstackclient.dist)
- papis (python310Packages.papis)
- papis.dist (python310Packages.papis.dist)
- prospector
- prospector.dist
- python310Packages.bugwarrior
- python310Packages.bugwarrior.dist
- python310Packages.cliff
- python310Packages.cliff.dist
- python310Packages.doc8
- python310Packages.doc8.dist
- python310Packages.dogpile-cache
- python310Packages.dogpile-cache.dist
- python310Packages.hacking
- python310Packages.hacking.dist
- python310Packages.keystoneauth1
- python310Packages.keystoneauth1.dist
- python310Packages.localstack-ext
- python310Packages.localstack-ext.dist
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
- python310Packages.plux
- python310Packages.plux.dist
- python310Packages.pynx584
- python310Packages.pynx584.dist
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
- python310Packages.stevedore
- python310Packages.stevedore.dist
- python310Packages.subliminal
- python310Packages.subliminal.dist
- python310Packages.tempest
- python310Packages.tempest.dist
- python310Packages.tern
- python310Packages.tern.dist
- python310Packages.virtualenvwrapper
- python310Packages.virtualenvwrapper.dist
- python311Packages.bandit
- python311Packages.bandit.dist
- python311Packages.bugwarrior
- python311Packages.bugwarrior.dist
- python311Packages.cliff
- python311Packages.cliff.dist
- python311Packages.doc8
- python311Packages.doc8.dist
- python311Packages.dogpile-cache
- python311Packages.dogpile-cache.dist
- python311Packages.hacking
- python311Packages.hacking.dist
- python311Packages.jenkins-job-builder
- python311Packages.jenkins-job-builder.dist
- python311Packages.keystoneauth1
- python311Packages.keystoneauth1.dist
- python311Packages.localstack
- python311Packages.localstack-ext
- python311Packages.localstack-ext.dist
- python311Packages.localstack.dist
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
- python311Packages.papis
- python311Packages.papis.dist
- python311Packages.plux
- python311Packages.plux.dist
- python311Packages.pynx584
- python311Packages.pynx584.dist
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
- python311Packages.stevedore
- python311Packages.stevedore.dist
- python311Packages.subliminal
- python311Packages.subliminal.dist
- python311Packages.tern
- python311Packages.tern.dist
- python311Packages.virtualenvwrapper
- python311Packages.virtualenvwrapper.dist

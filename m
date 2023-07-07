From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.geventhttpclient: 2.0.8 -> 2.0.9
Date: Fri, 07 Jul 2023 09:47:33 +0000
Message-ID: <232662.c1625152295@nixpkgs.nixlore.dev>
In-Reply-To: <232662@nixpkgs.nixlore.dev>
References: <232662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232662#issuecomment-1625152295
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 232662` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- devpi-client
- devpi-client.dist
- netbox_3_3
- python310Packages.optuna
- python310Packages.optuna.dist
- python310Packages.oslo-db
- python310Packages.oslo-db.dist
- python310Packages.subunit2sql
- python310Packages.subunit2sql.dist

  8 packages failed to build:

- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- python311Packages.dvclive
- python311Packages.dvclive.dist

  166 packages built:

- breezy (python310Packages.breezy)
- breezy.dist (python310Packages.breezy.dist)
- cabal2nix
- dep2nix
- dvc
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist
- errbot
- errbot.dist
- flatpak-builder
- flatpak-builder.doc
- flatpak-builder.installedTests
- flatpak-builder.man
- glanceclient (python310Packages.python-glanceclient)
- glanceclient.dist (python310Packages.python-glanceclient.dist)
- haskellPackages.cabal2nix-unstable
- heatclient (python310Packages.python-heatclient)
- heatclient.dist (python310Packages.python-heatclient.dist)
- hydra_unstable
- ironicclient (python310Packages.python-ironicclient)
- ironicclient.dist (python310Packages.python-ironicclient.dist)
- jenkins-job-builder (python310Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python310Packages.jenkins-job-builder.dist)
- klaus (python310Packages.klaus)
- klaus.dist (python310Packages.klaus.dist)
- manilaclient (python310Packages.python-manilaclient)
- manilaclient.dist (python310Packages.python-manilaclient.dist)
- netbox
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- openstackclient (python310Packages.python-openstackclient)
- openstackclient.dist (python310Packages.python-openstackclient.dist)
- python310Packages.check-manifest
- python310Packages.check-manifest.dist
- python310Packages.cliff
- python310Packages.cliff.dist
- python310Packages.dulwich
- python310Packages.dulwich.dist
- python310Packages.dvc-studio-client
- python310Packages.dvc-studio-client.dist
- python310Packages.dvclive
- python310Packages.dvclive.dist
- python310Packages.geventhttpclient
- python310Packages.geventhttpclient.dist
- python310Packages.hacking
- python310Packages.hacking.dist
- python310Packages.hg-git
- python310Packages.hg-git.dist
- python310Packages.keystoneauth1
- python310Packages.keystoneauth1.dist
- python310Packages.openstackdocstheme
- python310Packages.openstackdocstheme.dist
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
- python310Packages.scmrepo
- python310Packages.scmrepo.dist
- python310Packages.stestr
- python310Packages.stestr.dist
- python310Packages.tempest
- python310Packages.tempest.dist
- python311Packages.breezy
- python311Packages.breezy.dist
- python311Packages.check-manifest
- python311Packages.check-manifest.dist
- python311Packages.cliff
- python311Packages.cliff.dist
- python311Packages.dulwich
- python311Packages.dulwich.dist
- python311Packages.dvc-studio-client
- python311Packages.dvc-studio-client.dist
- python311Packages.geventhttpclient
- python311Packages.geventhttpclient.dist
- python311Packages.hacking
- python311Packages.hacking.dist
- python311Packages.hg-git
- python311Packages.hg-git.dist
- python311Packages.jenkins-job-builder
- python311Packages.jenkins-job-builder.dist
- python311Packages.keystoneauth1
- python311Packages.keystoneauth1.dist
- python311Packages.klaus
- python311Packages.klaus.dist
- python311Packages.openstackdocstheme
- python311Packages.openstackdocstheme.dist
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
- python311Packages.oslo-log
- python311Packages.oslo-log.dist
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
- python311Packages.python-manilaclient
- python311Packages.python-manilaclient.dist
- python311Packages.python-novaclient
- python311Packages.python-novaclient.dist
- python311Packages.python-openstackclient
- python311Packages.python-openstackclient.dist
- python311Packages.python-swiftclient
- python311Packages.python-swiftclient.dist
- python311Packages.scmrepo
- python311Packages.scmrepo.dist
- python311Packages.stestr
- python311Packages.stestr.dist
- python311Packages.tempest
- python311Packages.tempest.dist
- rabbitvcs
- rabbitvcs.cli
- rabbitvcs.dist
- reno
- reno.dist
- vcstool
- vcstool.dist
- xandikos
- xandikos.dist

From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dulwich: 0.20.50 -> 0.21.0
Date: Tue, 17 Jan 2023 23:21:43 +0000
Message-ID: <211221.c1386218220@nixpkgs.nixlore.dev>
In-Reply-To: <211221@nixpkgs.nixlore.dev>
References: <211221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211221#issuecomment-1386218220
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211221` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python310Packages.optuna

  39 packages failed to build:

- devpi-client
- dvc
- dvc-with-remotes
- poetry
- python310Packages.tempest
- python311Packages.breezy
- python311Packages.check-manifest
- python311Packages.cliff
- python311Packages.dulwich
- python311Packages.hacking
- python311Packages.hg-git
- python311Packages.jenkins-job-builder
- python311Packages.keystoneauth1
- python311Packages.klaus
- python311Packages.openstackdocstheme
- python311Packages.openstacksdk
- python311Packages.osc-lib
- python311Packages.oslo-concurrency
- python311Packages.oslo-config
- python311Packages.oslo-context
- python311Packages.oslo-db
- python311Packages.oslo-i18n
- python311Packages.oslo-log
- python311Packages.oslo-serialization
- python311Packages.oslo-utils
- python311Packages.python-cinderclient
- python311Packages.python-glanceclient
- python311Packages.python-heatclient
- python311Packages.python-ironicclient
- python311Packages.python-jenkins
- python311Packages.python-keystoneclient
- python311Packages.python-manilaclient
- python311Packages.python-novaclient
- python311Packages.python-openstackclient
- python311Packages.python-swiftclient
- python311Packages.scmrepo
- python311Packages.stestr
- python311Packages.subunit2sql
- python311Packages.tempest

  46 packages built:

- breezy (python310Packages.breezy)
- cabal2nix
- dep2nix
- errbot
- flatpak-builder
- glanceclient (python310Packages.python-glanceclient)
- haskellPackages.cabal2nix-unstable
- heatclient (python310Packages.python-heatclient)
- hydra_unstable
- ironicclient (python310Packages.python-ironicclient)
- jenkins-job-builder (python310Packages.jenkins-job-builder)
- klaus (python310Packages.klaus)
- manilaclient (python310Packages.python-manilaclient)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- openstackclient (python310Packages.python-openstackclient)
- python310Packages.check-manifest
- python310Packages.cliff
- python310Packages.dulwich
- python310Packages.hacking
- python310Packages.hg-git
- python310Packages.keystoneauth1
- python310Packages.openstackdocstheme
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
- python310Packages.python-jenkins
- python310Packages.python-keystoneclient
- python310Packages.python-novaclient
- swiftclient (python310Packages.python-swiftclient)
- python310Packages.scmrepo
- python310Packages.stestr
- python310Packages.subunit2sql
- rabbitvcs
- reno
- vcstool
- xandikos

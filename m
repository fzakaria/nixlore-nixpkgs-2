From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_aws-sdk-cpp:_1.9.150_=E2=86=92_1.9.238?=
Date: Tue, 19 Apr 2022 07:49:25 +0000
Message-ID: <169281.c1102227455@nixpkgs.nixlore.dev>
In-Reply-To: <169281@nixpkgs.nixlore.dev>
References: <169281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169281#issuecomment-1102227455
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169281` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover
- nixui
- python39Packages.spacy-transformers

  3 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  25 packages failed to build:

- haskellPackages.cabal2nix-unstable
- haskellPackages.hercules-ci-cli
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- hydra-unstable
- python310Packages.datafusion
- python310Packages.datasets
- python310Packages.google-cloud-bigquery
- python310Packages.ibis-framework
- python310Packages.tokenizers
- python310Packages.transformers
- python39Packages.datafusion
- python39Packages.datasets
- python39Packages.elegy
- python39Packages.flax
- python39Packages.google-cloud-bigquery
- python39Packages.ibis-framework
- python39Packages.intake
- python39Packages.optax
- python39Packages.tensorflow-datasets
- python39Packages.tokenizers
- python39Packages.transformers
- python39Packages.treex
- streamlit
- tests.trivial-builders.references

  93 packages built:

- arrow-cpp
- aws-sdk-cpp
- bundix
- cabal2nix
- cached-nix-shell
- cachix
- comma
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- fusionInventory
- gnome.gnome-packagekit
- gnome.gnome-software
- simple-scan (gnome.simple-scan)
- go2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- hci
- hercules-ci-agent
- home-manager
- hubstaff
- libnixxml
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.packagekit-qt (libsForQt515.packagekit-qt ,plasma5Packages.packagekit-qt)
- libsForQt512.packagekit-qt
- libsForQt514.packagekit-qt
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixVersions.nix_2_7 ,nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-eval-jobs
- nix-index
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-docker
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-serve
- nix-simple-deploy
- nix-template
- nix-update
- nix-update-source
- nixVersions.nix_2_3
- nixVersions.nix_2_4
- nixVersions.nix_2_5
- nixVersions.nix_2_6
- nixVersions.unstable
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- node2nix
- nvfetcher
- packagekit
- pantheon.appcenter
- pantheon.elementary-onboarding
- parquet-tools
- prefetch-yarn-deps
- python310Packages.nix-kernel
- python310Packages.nixpkgs
- python310Packages.pyarrow
- python310Packages.pythonix
- python310Packages.snowflake-connector-python
- python310Packages.snowflake-sqlalchemy
- python39Packages.apache-beam
- python39Packages.intake-parquet
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pyarrow
- python39Packages.pythonix
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- rnix-lsp
- system-config-printer
- terranix
- update-nix-fetchgit
- vgo2nix
- vulnix
- yarn2nix

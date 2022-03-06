From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] AWS C/C++ library bumps
Date: Sun, 06 Mar 2022 00:29:05 +0000
Message-ID: <160281.c1059860223@nixpkgs.nixlore.dev>
In-Reply-To: <160281@nixpkgs.nixlore.dev>
References: <160281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160281#issuecomment-1059860223
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 160281` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover
- nixui
- ovftool

  3 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  5 packages failed to build:

- nix-doc
- nix-plugins
- python310Packages.tokenizers
- python310Packages.transformers
- streamlit

  121 packages built:

- arrow-cpp
- aws-c-auth
- aws-c-cal
- aws-c-common
- aws-c-compression
- aws-c-event-stream
- aws-c-http
- aws-c-io
- aws-c-mqtt
- aws-c-s3
- aws-c-sdkutils
- aws-checksums
- aws-crt-cpp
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
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- hci
- hercules-ci-agent
- home-manager
- hubstaff
- hydra-unstable
- libnixxml
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.packagekit-qt (libsForQt515.packagekit-qt ,plasma5Packages.packagekit-qt)
- libsForQt512.packagekit-qt
- libsForQt514.packagekit-qt
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixVersions.nix_2_6 ,nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-index
- nix-pin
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
- nixVersions.unstable
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- nvfetcher
- packagekit
- pantheon.appcenter
- pantheon.elementary-onboarding
- parquet-tools
- prefetch-yarn-deps
- python310Packages.datafusion
- python310Packages.datasets
- python310Packages.google-cloud-bigquery
- python310Packages.ibis-framework
- python310Packages.nix-kernel
- python310Packages.nixpkgs
- python310Packages.pyarrow
- python310Packages.pythonix
- python310Packages.snowflake-connector-python
- python310Packages.snowflake-sqlalchemy
- python39Packages.apache-beam
- python39Packages.datafusion
- python39Packages.datasets
- python39Packages.google-cloud-bigquery
- python39Packages.ibis-framework
- python39Packages.intake
- python39Packages.intake-parquet
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pyarrow
- python39Packages.pythonix
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.spacy-transformers
- python39Packages.tensorflow-datasets
- python39Packages.tokenizers
- python39Packages.transformers
- rnix-lsp
- s2n-tls
- system-config-printer
- terranix
- tests.trivial-builders.references
- update-nix-fetchgit
- vgo2nix
- vulnix
- yarn2nix

only preexisting failures

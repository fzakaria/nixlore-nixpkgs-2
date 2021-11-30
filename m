From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-21.11] aws-c-*: bump to latest
Date: Tue, 30 Nov 2021 07:23:34 +0000
Message-ID: <147978.c982354451@nixpkgs.nixlore.dev>
In-Reply-To: <147978@nixpkgs.nixlore.dev>
References: <147978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147978#issuecomment-982354451
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 147978` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ovftool

  3 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  2 packages failed to build:

- nix-eval-jobs
- nix-plugins

  106 packages built:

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
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- fusionInventory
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
- hubstaff
- hydra-unstable
- libnixxml
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixStable ,nix_2_3)
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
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
- nixUnstable
- nix_2_4
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- nixui
- nvfetcher
- parquet-tools
- prefetch-yarn-deps
- python38Packages.datasets
- python38Packages.google-cloud-bigquery
- python38Packages.intake
- python38Packages.intake-parquet
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pyarrow
- python38Packages.pythonix
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python38Packages.spacy-transformers
- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.datasets
- python39Packages.google-cloud-bigquery
- python39Packages.intake
- python39Packages.intake-parquet
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pyarrow
- python39Packages.pythonix
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.spacy-transformers
- python39Packages.tokenizers
- python39Packages.transformers
- rnix-lsp
- s2n-tls
- terranix
- tests.trivial-builders.references
- update-nix-fetchgit
- vgo2nix
- vulnix
- yarn2nix

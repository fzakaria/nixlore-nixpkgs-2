From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] AWS C/C++ library bumps
Date: Sun, 01 May 2022 00:51:56 +0000
Message-ID: <171063.c1114086637@nixpkgs.nixlore.dev>
In-Reply-To: <171063@nixpkgs.nixlore.dev>
References: <171063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171063#issuecomment-1114086637
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 171063` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover
- python39Packages.spacy-transformers

  4 packages failed to build:

- hydra-unstable
- python310Packages.tokenizers
- python310Packages.transformers
- streamlit

  122 packages built:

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
- discover (libsForQt5.discover)
- dydisnix
- fusionInventory
- gnome.gnome-packagekit
- gnome.gnome-software
- gnome.simple-scan
- go2nix
- hci
- hercules-ci-agent
- home-manager
- libnixxml
- libsForQt5.packagekit-qt
- libsForQt512.packagekit-qt
- libsForQt514.packagekit-qt
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixFlakes ,nixStable)
- nix-binary-cache
- nix-bundle
- nix-direnv (nix-direnv-flakes)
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
- nix-review (nixpkgs-review)
- nix-serve
- nix-simple-deploy
- nix-template
- nix-update
- nix-update-source
- nixUnstable (nixVersions.unstable)
- nix_2_3 (nixVersions.nix_2_3)
- nix_2_4 (nixVersions.nix_2_4)
- nix_2_5 (nixVersions.nix_2_5)
- nix_2_6 (nixVersions.nix_2_6)
- nixVersions.nix_2_7
- nixos-generators
- nixos-install-tools
- nixos-option
- nixos-rebuild
- nixos-shell
- node2nix
- nvfetcher
- packagekit
- pantheon.appcenter
- pantheon.elementary-onboarding
- parquet-tools
- prefetch-yarn-deps
- python310Packages.datafusion
- python310Packages.datasets
- python310Packages.db-dtypes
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
- python39Packages.db-dtypes
- python39Packages.elegy
- python39Packages.flax
- python39Packages.google-cloud-bigquery
- python39Packages.ibis-framework
- python39Packages.intake
- python39Packages.intake-parquet
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.optax
- python39Packages.pyarrow
- python39Packages.pythonix
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.tensorflow-datasets
- python39Packages.tokenizers
- python39Packages.transformers
- python39Packages.treex
- rnix-lsp
- s2n (s2n-tls)
- system-config-printer
- terranix
- update-nix-fetchgit
- vgo2nix
- vulnix
- wp4nix
- yarn2nix

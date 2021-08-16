From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.google*: follow up to #133298
Date: Mon, 16 Aug 2021 13:22:55 +0000
Message-ID: <134309.c899506929@nixpkgs.nixlore.dev>
In-Reply-To: <134309@nixpkgs.nixlore.dev>
References: <134309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134309#issuecomment-899506929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 134309` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build and already failed to build on hydra master:

- python38Packages.pathy: log was empty
- python38Packages.spacy: log was empty
- python38Packages.spacy-transformers: log was empty
- python38Packages.textacy: log was empty
- python39Packages.pathy: log was empty
- python39Packages.spacy: log was empty
- python39Packages.spacy-transformers: log was empty
- python39Packages.textacy: log was empty

45 packages built:

- dvc-with-remotes
- home-assistant
- python38Packages.gensim
- python38Packages.google-cloud-appengine-logging
- python38Packages.google-cloud-asset
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-bigquery-logging
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-datacatalog
- python38Packages.google-cloud-iam-logging
- python38Packages.google-cloud-iot
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-pubsub
- python38Packages.google-cloud-resource-manager
- python38Packages.google-cloud-secret-manager
- python38Packages.google-cloud-securitycenter
- python38Packages.google-cloud-spanner
- python38Packages.google-cloud-storage
- python38Packages.google-cloud-tasks
- python38Packages.grpc-google-iam-v1
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-appengine-logging
- python39Packages.google-cloud-asset
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-bigquery-logging
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-container
- python39Packages.google-cloud-datacatalog
- python39Packages.google-cloud-iam-logging
- python39Packages.google-cloud-iot
- python39Packages.google-cloud-kms
- python39Packages.google-cloud-pubsub
- python39Packages.google-cloud-resource-manager
- python39Packages.google-cloud-secret-manager
- python39Packages.google-cloud-securitycenter
- python39Packages.google-cloud-spanner
- python39Packages.google-cloud-storage
- python39Packages.google-cloud-tasks
- python39Packages.grpc-google-iam-v1
- python39Packages.smart-open
- snakemake

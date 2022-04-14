From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libcst: fix build on darwin
Date: Thu, 14 Apr 2022 00:40:56 +0000
Message-ID: <168560.c1098602020@nixpkgs.nixlore.dev>
In-Reply-To: <168560@nixpkgs.nixlore.dev>
References: <168560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168560#issuecomment-1098602020
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 168560` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- python310Packages.gensim
- python310Packages.pathy
- python310Packages.smart-open
- python310Packages.spacy
- python310Packages.spacy-transformers
- python310Packages.textacy
- python39Packages.gensim
- python39Packages.pathy
- python39Packages.smart-open
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy
- snakemake

  5 packages failed to build:

- python310Packages.flake8-bugbear
- python310Packages.google-cloud-bigquery
- python310Packages.hypothesmith
- python39Packages.flake8-bugbear
- python39Packages.hypothesmith

  64 packages built:

- dvc-with-remotes
- python310Packages.gcsfs
- python310Packages.google-cloud-asset
- python310Packages.google-cloud-automl
- python310Packages.google-cloud-bigquery-datatransfer
- python310Packages.google-cloud-bigtable
- python310Packages.google-cloud-container
- python310Packages.google-cloud-datacatalog
- python310Packages.google-cloud-dataproc
- python310Packages.google-cloud-datastore
- python310Packages.google-cloud-dlp
- python310Packages.google-cloud-error-reporting
- python310Packages.google-cloud-iam
- python310Packages.google-cloud-iot
- python310Packages.google-cloud-kms
- python310Packages.google-cloud-language
- python310Packages.google-cloud-monitoring
- python310Packages.google-cloud-os-config
- python310Packages.google-cloud-pubsub
- python310Packages.google-cloud-redis
- python310Packages.google-cloud-secret-manager
- python310Packages.google-cloud-securitycenter
- python310Packages.google-cloud-spanner
- python310Packages.google-cloud-speech
- python310Packages.google-cloud-storage
- python310Packages.google-cloud-tasks
- python310Packages.google-cloud-texttospeech
- python310Packages.google-cloud-translate
- python310Packages.google-cloud-vision
- python310Packages.google-cloud-websecurityscanner
- python310Packages.google-nest-sdm
- python310Packages.libcst
- python39Packages.gcsfs
- python39Packages.google-cloud-asset
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-bigquery-datatransfer
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-container
- python39Packages.google-cloud-datacatalog
- python39Packages.google-cloud-dataproc
- python39Packages.google-cloud-datastore
- python39Packages.google-cloud-dlp
- python39Packages.google-cloud-error-reporting
- python39Packages.google-cloud-iam
- python39Packages.google-cloud-iot
- python39Packages.google-cloud-kms
- python39Packages.google-cloud-language
- python39Packages.google-cloud-monitoring
- python39Packages.google-cloud-os-config
- python39Packages.google-cloud-pubsub
- python39Packages.google-cloud-redis
- python39Packages.google-cloud-secret-manager
- python39Packages.google-cloud-securitycenter
- python39Packages.google-cloud-spanner
- python39Packages.google-cloud-speech
- python39Packages.google-cloud-storage
- python39Packages.google-cloud-tasks
- python39Packages.google-cloud-texttospeech
- python39Packages.google-cloud-translate
- python39Packages.google-cloud-vision
- python39Packages.google-cloud-websecurityscanner
- python39Packages.google-nest-sdm
- python39Packages.libcst

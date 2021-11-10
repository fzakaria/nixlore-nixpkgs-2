From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cachetools: 4.2.3 -> 4.2.4
Date: Wed, 10 Nov 2021 12:38:04 +0000
Message-ID: <145330.c965092715@nixpkgs.nixlore.dev>
In-Reply-To: <145330@nixpkgs.nixlore.dev>
References: <145330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145330#issuecomment-965092715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 145330` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

19 packages marked as broken and skipped:

- privacyidea
- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.pywick
- python38Packages.rl-coach
- python38Packages.shap
- python38Packages.skorch
- python39Packages.arviz
- python39Packages.dm-sonnet
- python39Packages.graph_nets
- python39Packages.optuna
- python39Packages.pymc3
- python39Packages.pywick
- python39Packages.rl-coach
- python39Packages.shap
- python39Packages.skorch

  4 packages failed to build and already failed to build on hydra master:

- python38Packages.cirq: log was empty
- python38Packages.einops: log was empty
- python39Packages.cirq: log was empty
- python39Packages.einops: log was empty

  10 packages failed to build and are new build failures:

- python38Packages.ignite: log was empty
- python38Packages.rising: log was empty
- python38Packages.test-tube: log was empty
- python39Packages.cirq-google: log was empty
- python39Packages.ignite: log was empty
- python39Packages.rising: log was empty
- python39Packages.slicer: log was empty
- python39Packages.spacy-transformers: log was empty
- python39Packages.test-tube: log was empty
- s3ql: log was empty

191 packages built:

- beancount (python39Packages.beancount)
- checkov
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- fava
- gcalcli
- git-annex-remote-googledrive
- home-assistant
- kmymoney
- ledger2beancount
- lieer
- matrix-commander
- mirage-im
- mopidy-podcast
- mopidy-youtube
- opsdroid
- pantalaimon
- python38Packages.angr
- python38Packages.angrcli
- python38Packages.angrop
- python38Packages.beancount
- python38Packages.beancount_docverif
- python38Packages.cachetools
- python38Packages.carbon
- python38Packages.certbot-dns-google
- python38Packages.chirpstack-api
- python38Packages.cirq-google
- python38Packages.claripy
- python38Packages.coapthon3
- python38Packages.drivelib
- python38Packages.gcsfs
- python38Packages.gensim
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-auth-oauthlib
- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-appengine-logging
- python38Packages.google-cloud-asset
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-bigquery-datatransfer
- python38Packages.google-cloud-bigquery-logging
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-core
- python38Packages.google-cloud-datacatalog
- python38Packages.google-cloud-dataproc
- python38Packages.google-cloud-datastore
- python38Packages.google-cloud-dlp
- python38Packages.google-cloud-dns
- python38Packages.google-cloud-error-reporting
- python38Packages.google-cloud-firestore
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-iam-logging
- python38Packages.google-cloud-iot
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-language
- python38Packages.google-cloud-logging
- python38Packages.google-cloud-monitoring
- python38Packages.google-cloud-org-policy
- python38Packages.google-cloud-os-config
- python38Packages.google-cloud-pubsub
- python38Packages.google-cloud-redis
- python38Packages.google-cloud-resource-manager
- python38Packages.google-cloud-runtimeconfig
- python38Packages.google-cloud-secret-manager
- python38Packages.google-cloud-securitycenter
- python38Packages.google-cloud-spanner
- python38Packages.google-cloud-speech
- python38Packages.google-cloud-storage
- python38Packages.google-cloud-tasks
- python38Packages.google-cloud-testutils
- python38Packages.google-cloud-texttospeech
- python38Packages.google-cloud-trace
- python38Packages.google-cloud-translate
- python38Packages.google-cloud-videointelligence
- python38Packages.google-cloud-vision
- python38Packages.google-cloud-websecurityscanner
- python38Packages.google-resumable-media
- python38Packages.gspread
- python38Packages.ihatemoney
- python38Packages.kubernetes
- python38Packages.locationsharinglib
- python38Packages.matrix-nio
- python38Packages.oauthenticator
- python38Packages.openshift
- python38Packages.pathy
- python38Packages.premailer
- python38Packages.py-air-control
- python38Packages.py-air-control-exporter
- python38Packages.pydrive
- python38Packages.pysmappee
- python38Packages.python-telegram-bot
- python38Packages.slicer
- python38Packages.smart-open
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python38Packages.uproot3
- python38Packages.weboob
- python38Packages.woob
- python39Packages.angr
- python39Packages.angrcli
- python39Packages.angrop
- python39Packages.beancount_docverif
- python39Packages.cachetools
- python39Packages.carbon
- python39Packages.certbot-dns-google
- python39Packages.chirpstack-api
- python39Packages.claripy
- python39Packages.coapthon3
- python39Packages.drivelib
- python39Packages.gcsfs
- python39Packages.gensim
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-auth
- python39Packages.google-auth-httplib2
- python39Packages.google-auth-oauthlib
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-appengine-logging
- python39Packages.google-cloud-asset
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-bigquery-datatransfer
- python39Packages.google-cloud-bigquery-logging
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-container
- python39Packages.google-cloud-core
- python39Packages.google-cloud-datacatalog
- python39Packages.google-cloud-dataproc
- python39Packages.google-cloud-datastore
- python39Packages.google-cloud-dlp
- python39Packages.google-cloud-dns
- python39Packages.google-cloud-error-reporting
- python39Packages.google-cloud-firestore
- python39Packages.google-cloud-iam
- python39Packages.google-cloud-iam-logging
- python39Packages.google-cloud-iot
- python39Packages.google-cloud-kms
- python39Packages.google-cloud-language
- python39Packages.google-cloud-logging
- python39Packages.google-cloud-monitoring
- python39Packages.google-cloud-org-policy
- python39Packages.google-cloud-os-config
- python39Packages.google-cloud-pubsub
- python39Packages.google-cloud-redis
- python39Packages.google-cloud-resource-manager
- python39Packages.google-cloud-runtimeconfig
- python39Packages.google-cloud-secret-manager
- python39Packages.google-cloud-securitycenter
- python39Packages.google-cloud-spanner
- python39Packages.google-cloud-speech
- python39Packages.google-cloud-storage
- python39Packages.google-cloud-tasks
- python39Packages.google-cloud-testutils
- python39Packages.google-cloud-texttospeech
- python39Packages.google-cloud-trace
- python39Packages.google-cloud-translate
- python39Packages.google-cloud-videointelligence
- python39Packages.google-cloud-vision
- python39Packages.google-cloud-websecurityscanner
- python39Packages.google-resumable-media
- python39Packages.gspread
- python39Packages.ihatemoney
- python39Packages.kubernetes
- python39Packages.locationsharinglib
- python39Packages.matrix-nio
- python39Packages.oauthenticator
- python39Packages.openshift
- python39Packages.pathy
- python39Packages.premailer
- python39Packages.py-air-control
- python39Packages.py-air-control-exporter
- python39Packages.pydrive
- python39Packages.pysmappee
- python39Packages.python-telegram-bot
- python39Packages.smart-open
- python39Packages.spacy
- python39Packages.textacy
- python39Packages.uproot3
- python39Packages.weboob
- python39Packages.woob
- snakemake
- weechatScripts.weechat-matrix

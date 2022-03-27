From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.google-cloud-core: 2.2.2 -> 2.2.3
Date: Sun, 27 Mar 2022 22:50:11 +0000
Message-ID: <165985.c1080035868@nixpkgs.nixlore.dev>
In-Reply-To: <165985@nixpkgs.nixlore.dev>
References: <165985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165985#issuecomment-1080035868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 165985` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and already failed to build on hydra master:

- dvc-with-remotes: plain log <https://termbin.com/q6om>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/7c9c2df81f4bcaf822e18a491edb5541/raw/index.html>
- python310Packages.google-cloud-bigquery: plain log <https://termbin.com/47el>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/bb30f971dc4da16a2fe2d6c62fed35a3/raw/index.html>
- python39Packages.google-cloud-bigquery: plain log <https://termbin.com/xof5>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/d2e9883bbb78a5354631639869f1faa6/raw/index.html>

41 packages built:

- python310Packages.gcsfs
- python310Packages.gensim
- python310Packages.google-cloud-automl
- python310Packages.google-cloud-bigtable
- python310Packages.google-cloud-core
- python310Packages.google-cloud-datastore
- python310Packages.google-cloud-dns
- python310Packages.google-cloud-error-reporting
- python310Packages.google-cloud-firestore
- python310Packages.google-cloud-logging
- python310Packages.google-cloud-resource-manager
- python310Packages.google-cloud-runtimeconfig
- python310Packages.google-cloud-spanner
- python310Packages.google-cloud-storage
- python310Packages.google-cloud-trace
- python310Packages.google-cloud-translate
- python310Packages.pathy
- python310Packages.smart-open
- python39Packages.gcsfs
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-core
- python39Packages.google-cloud-datastore
- python39Packages.google-cloud-dns
- python39Packages.google-cloud-error-reporting
- python39Packages.google-cloud-firestore
- python39Packages.google-cloud-logging
- python39Packages.google-cloud-resource-manager
- python39Packages.google-cloud-runtimeconfig
- python39Packages.google-cloud-spanner
- python39Packages.google-cloud-storage
- python39Packages.google-cloud-trace
- python39Packages.google-cloud-translate
- python39Packages.pathy
- python39Packages.smart-open
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy
- snakemake
- wal_e

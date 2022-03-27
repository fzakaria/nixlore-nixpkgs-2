From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.google-auth-oauthlib: 0.4.6 -> 0.5.1
Date: Sun, 27 Mar 2022 23:33:39 +0000
Message-ID: <165984.c1080044479@nixpkgs.nixlore.dev>
In-Reply-To: <165984@nixpkgs.nixlore.dev>
References: <165984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165984#issuecomment-1080044479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 165984` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- python39Packages.dm-sonnet
- python39Packages.graph_nets
- python39Packages.optuna
- python39Packages.pywick
- python39Packages.rl-coach
- python39Packages.shap
- python39Packages.skorch

  2 packages failed to build and already failed to build on hydra master:

- python39Packages.elegy: log was empty
- python39Packages.treex: log was empty

  20 packages failed to build and are new build failures:

- python39Packages.augmax: log was empty
- python39Packages.boxx: log was empty
- python39Packages.bpycv: log was empty
- python39Packages.dm-haiku: log was empty
- python39Packages.einops: log was empty
- python39Packages.ffcv: log was empty
- python39Packages.flax: log was empty
- python39Packages.ignite: log was empty
- python39Packages.objax: log was empty
- python39Packages.optax: log was empty
- python39Packages.qiskit: log was empty
- python39Packages.qiskit-machine-learning: log was empty
- python39Packages.rising: log was empty
- python39Packages.slicer: log was empty
- python39Packages.spacy-transformers: log was empty
- python39Packages.stanza: log was empty
- python39Packages.test-tube: log was empty
- python39Packages.torch-tb-profiler: log was empty
- python39Packages.torchinfo: log was empty
- python39Packages.zcs: log was empty

21 packages built:

- beancount (python39Packages.beancount)
- fava
- git-annex-remote-googledrive
- home-assistant-component-tests.nest
- ledger2beancount
- python310Packages.beancount
- python310Packages.beancount_docverif
- python310Packages.drivelib
- python310Packages.gcsfs
- python310Packages.google-auth-oauthlib
- python310Packages.google-nest-sdm
- python310Packages.gspread
- python310Packages.oauthenticator
- python39Packages.beancount_docverif
- python39Packages.drivelib
- python39Packages.gcsfs
- python39Packages.google-auth-oauthlib
- python39Packages.google-nest-sdm
- python39Packages.gspread
- python39Packages.oauthenticator
- s3ql

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.google-cloud-storage: 1.44.0 -> 2.0.0
Date: Mon, 17 Jan 2022 12:31:46 +0000
Message-ID: <155286.c1014471678@nixpkgs.nixlore.dev>
In-Reply-To: <155286@nixpkgs.nixlore.dev>
References: <155286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155286#issuecomment-1014471678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 155286` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build and already failed to build on hydra master:

- python310Packages.spacy: log was empty
- python310Packages.spacy-transformers: log was empty
- python310Packages.textacy: log was empty
- python39Packages.spacy: log was empty
- python39Packages.spacy-transformers: log was empty
- python39Packages.textacy: log was empty

16 packages built:

- dvc-with-remotes
- python310Packages.gcsfs
- python310Packages.gensim
- python310Packages.google-cloud-automl
- python310Packages.google-cloud-bigquery
- python310Packages.google-cloud-storage
- python310Packages.pathy
- python310Packages.smart-open
- python39Packages.gcsfs
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-storage
- python39Packages.pathy
- python39Packages.smart-open
- snakemake

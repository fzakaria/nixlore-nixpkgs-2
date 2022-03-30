From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.azure-storage-blob: 12.10.0 -> 12.11.0
Date: Wed, 30 Mar 2022 00:41:37 +0000
Message-ID: <166181.c1082501355@nixpkgs.nixlore.dev>
In-Reply-To: <166181@nixpkgs.nixlore.dev>
References: <166181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166181#issuecomment-1082501355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 166181` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and already failed to build on hydra master:

- dvc-with-remotes: plain log <https://termbin.com/leq1>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/3d3d3d59485e0b1e68a7ca60177583eb/raw/index.html>
- python310Packages.snowflake-connector-python: plain log <https://termbin.com/7yfz>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/5aaa513e6c4ccf1c7d95c36609b60573/raw/index.html>
- python310Packages.snowflake-sqlalchemy: log was empty
- python39Packages.snowflake-connector-python: plain log <https://termbin.com/0egg>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/c4b7a3785822dcbfaa8ccd08ec900d36/raw/index.html>
- python39Packages.snowflake-sqlalchemy: log was empty

15 packages built:

- appdaemon
- azure-cli
- barman
- python310Packages.azure-storage-blob
- python310Packages.gensim
- python310Packages.pathy
- python310Packages.smart-open
- python39Packages.azure-storage-blob
- python39Packages.gensim
- python39Packages.pathy
- python39Packages.smart-open
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy
- snakemake

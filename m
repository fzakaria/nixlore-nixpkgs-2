From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-cpp: 1.32.1 -> 1.38.0
Date: Tue, 08 Mar 2022 12:24:33 +0000
Message-ID: <163205.c1061723315@nixpkgs.nixlore.dev>
In-Reply-To: <163205@nixpkgs.nixlore.dev>
References: <163205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163205#issuecomment-1061723315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 163205` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and already failed to build on hydra master:

- python310Packages.tokenizers: log was empty
- python310Packages.transformers: log was empty
- streamlit: log was empty

23 packages built:

- arrow-cpp
- google-cloud-cpp
- parquet-tools
- python310Packages.datafusion
- python310Packages.datasets
- python310Packages.google-cloud-bigquery
- python310Packages.ibis-framework
- python310Packages.pyarrow
- python310Packages.snowflake-connector-python
- python310Packages.snowflake-sqlalchemy
- python39Packages.apache-beam
- python39Packages.datafusion
- python39Packages.datasets
- python39Packages.google-cloud-bigquery
- python39Packages.ibis-framework
- python39Packages.intake
- python39Packages.intake-parquet
- python39Packages.pyarrow
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.spacy-transformers
- python39Packages.tokenizers
- python39Packages.transformers

From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: fix build by overriding abseil-cpp cxxStandard
Date: Mon, 18 Apr 2022 21:08:19 +0000
Message-ID: <169220.c1101769327@nixpkgs.nixlore.dev>
In-Reply-To: <169220@nixpkgs.nixlore.dev>
References: <169220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169220#issuecomment-1101769327
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169220` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.spacy-transformers

  29 packages failed to build:

- arrow-cpp
- parquet-tools
- python310Packages.datafusion
- python310Packages.datasets
- python310Packages.google-cloud-bigquery
- python310Packages.ibis-framework
- python310Packages.pyarrow
- python310Packages.snowflake-connector-python
- python310Packages.snowflake-sqlalchemy
- python310Packages.tokenizers
- python310Packages.transformers
- python39Packages.apache-beam
- python39Packages.datafusion
- python39Packages.datasets
- python39Packages.elegy
- python39Packages.flax
- python39Packages.google-cloud-bigquery
- python39Packages.ibis-framework
- python39Packages.intake
- python39Packages.intake-parquet
- python39Packages.optax
- python39Packages.pyarrow
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.tensorflow-datasets
- python39Packages.tokenizers
- python39Packages.transformers
- python39Packages.treex
- streamlit

  1 package built:

- google-cloud-cpp

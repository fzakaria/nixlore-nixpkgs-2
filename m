From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 6.0.1 -> 7.0.0
Date: Sun, 06 Feb 2022 18:29:06 +0000
Message-ID: <158157.c1030887909@nixpkgs.nixlore.dev>
In-Reply-To: <158157@nixpkgs.nixlore.dev>
References: <158157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158157#issuecomment-1030887909
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 158157` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python39Packages.spacy-transformers
- streamlit

  13 packages failed to build:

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
- python39Packages.ibis-framework
- python39Packages.intake
- python39Packages.tensorflow-datasets

  11 packages built:

- arrow-cpp (parquet-cpp)
- parquet-tools
- python39Packages.datafusion
- python39Packages.datasets
- python39Packages.google-cloud-bigquery
- python39Packages.intake-parquet
- python39Packages.pyarrow
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.tokenizers
- python39Packages.transformers

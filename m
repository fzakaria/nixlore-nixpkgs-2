From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 6.0.1 -> 7.0.0
Date: Sat, 05 Feb 2022 00:52:42 +0000
Message-ID: <158157.c1030470551@nixpkgs.nixlore.dev>
In-Reply-To: <158157@nixpkgs.nixlore.dev>
References: <158157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158157#issuecomment-1030470551
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 158157` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python310Packages.apache-beam
- python310Packages.tokenizers
- python310Packages.transformers
- python39Packages.apache-beam
- python39Packages.spacy-transformers
- python39Packages.tensorflow-datasets

  21 packages built:

- arrow-cpp
- parquet-tools
- python310Packages.datafusion
- python310Packages.datasets
- python310Packages.google-cloud-bigquery
- python310Packages.ibis-framework
- python310Packages.pyarrow
- python310Packages.snowflake-connector-python
- python310Packages.snowflake-sqlalchemy
- python39Packages.datafusion
- python39Packages.datasets
- python39Packages.google-cloud-bigquery
- python39Packages.ibis-framework
- python39Packages.intake
- python39Packages.intake-parquet
- python39Packages.pyarrow
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.tokenizers
- python39Packages.transformers
- streamlit

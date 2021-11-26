From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] arrow-cpp: 6.0.0 -> 6.0.1
Date: Fri, 26 Nov 2021 20:48:17 +0000
Message-ID: <146823.c980430154@nixpkgs.nixlore.dev>
In-Reply-To: <146823@nixpkgs.nixlore.dev>
References: <146823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146823#issuecomment-980430154
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146823` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.spacy-transformers
- python39Packages.spacy-transformers

  7 packages failed to build:

- python38Packages.google-cloud-bigquery
- python38Packages.intake
- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.intake
- python39Packages.tokenizers
- python39Packages.transformers

  13 packages built:

- arrow-cpp (parquet-cpp)
- parquet-tools
- python38Packages.datasets
- python38Packages.intake-parquet
- python38Packages.pyarrow
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python39Packages.datasets
- python39Packages.google-cloud-bigquery
- python39Packages.intake-parquet
- python39Packages.pyarrow
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy

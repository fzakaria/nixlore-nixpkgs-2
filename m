From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] minio: 2021-10-27T16-29-42Z -> 2022-01-08T03-11-54Z
Date: Sat, 05 Mar 2022 23:28:37 +0000
Message-ID: <155376.c1059850308@nixpkgs.nixlore.dev>
In-Reply-To: <155376@nixpkgs.nixlore.dev>
References: <155376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155376#issuecomment-1059850308
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 155376` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python38Packages.datasets
- python38Packages.google-cloud-bigquery
- python38Packages.intake
- python38Packages.intake-parquet
- python38Packages.pyarrow
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python38Packages.spacy-transformers
- python38Packages.tokenizers
- python38Packages.transformers

  13 packages built:

- arrow-cpp
- minio
- parquet-tools
- python39Packages.datasets
- python39Packages.google-cloud-bigquery
- python39Packages.intake
- python39Packages.intake-parquet
- python39Packages.pyarrow
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.spacy-transformers
- python39Packages.tokenizers
- python39Packages.transformers

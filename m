From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.snowflake-connector-python: fix build dependencies
Date: Wed, 09 Aug 2023 16:00:28 +0000
Message-ID: <248072.c1671705621@nixpkgs.nixlore.dev>
In-Reply-To: <248072@nixpkgs.nixlore.dev>
References: <248072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248072#issuecomment-1671705621
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 248072` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.snowflake-sqlalchemy
- python310Packages.snowflake-sqlalchemy.dist
- python311Packages.snowflake-sqlalchemy
- python311Packages.snowflake-sqlalchemy.dist

  4 packages failed to build:

- python310Packages.dbt-snowflake
- python310Packages.dbt-snowflake.dist
- python311Packages.dbt-snowflake
- python311Packages.dbt-snowflake.dist

  4 packages built:

- python310Packages.snowflake-connector-python
- python310Packages.snowflake-connector-python.dist
- python311Packages.snowflake-connector-python
- python311Packages.snowflake-connector-python.dist

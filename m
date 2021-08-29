From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.snowflake-connector-python: 2.5.1 -> 2.6.0
Date: Sun, 29 Aug 2021 05:17:48 +0000
Message-ID: <136075.c907731174@nixpkgs.nixlore.dev>
In-Reply-To: <136075@nixpkgs.nixlore.dev>
References: <136075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136075#issuecomment-907731174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136075` at cc20a5ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:69:5:
```
   |
69 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 136075` at cc20a5ba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:69:5:
```
   |
69 |     maintainers = with maintainers; [ ];
   |     ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.snowflake-sqlalchemy: 1.2.4 -> 1.3.1
Date: Mon, 23 Aug 2021 08:23:23 +0000
Message-ID: <135237.c903550458@nixpkgs.nixlore.dev>
In-Reply-To: <135237@nixpkgs.nixlore.dev>
References: <135237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135237#issuecomment-903550458
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135237` at a5666bd1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.snowflake-sqlalchemy
- python39Packages.snowflake-sqlalchemy

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-sqlalchemy/default.nix:30:5:
```
   |
30 |     maintainers = [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 135237` at a5666bd1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.snowflake-sqlalchemy
- python39Packages.snowflake-sqlalchemy

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-sqlalchemy/default.nix:30:5:
```
   |
30 |     maintainers = [ ];
   |     ^
```

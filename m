From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_jdbc: 42.2.5 -> 42.2.20
Date: Sat, 01 May 2021 08:24:32 +0000
Message-ID: <121367.c830579640@nixpkgs.nixlore.dev>
In-Reply-To: <121367@nixpkgs.nixlore.dev>
References: <121367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121367#issuecomment-830579640
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121367` at f722f8d5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- keycloak
- liquibase
- postgresql_jdbc
- squirrel-sql

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/java-modules/postgresql_jdbc/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 121367` at f722f8d5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- keycloak
- liquibase
- postgresql_jdbc
- squirrel-sql

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/java-modules/postgresql_jdbc/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```

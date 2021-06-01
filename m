From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.aiosmb: 0.2.41 -> 0.2.44
Date: Tue, 01 Jun 2021 15:40:31 +0000
Message-ID: <125237.c852228565@nixpkgs.nixlore.dev>
In-Reply-To: <125237@nixpkgs.nixlore.dev>
References: <125237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125237#issuecomment-852228565
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125237` at 59f0b563 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built successfully:

- python38Packages.aiosmb
- python38Packages.certvalidator
- python38Packages.lsassy
- python38Packages.minikerberos
- python38Packages.msldap
- python38Packages.oscrypto
- python38Packages.pypykatz
- python38Packages.signify
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python38Packages.winsspi
- python39Packages.aiosmb
- python39Packages.certvalidator
- python39Packages.lsassy
- python39Packages.minikerberos
- python39Packages.msldap
- python39Packages.oscrypto
- python39Packages.pypykatz
- python39Packages.signify
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.winsspi

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/oscrypto/default.nix:38:3:
```
   |
38 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 125237` at 59f0b563 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built successfully:

- python38Packages.aiosmb
- python38Packages.certvalidator
- python38Packages.lsassy
- python38Packages.minikerberos
- python38Packages.msldap
- python38Packages.oscrypto
- python38Packages.pypykatz
- python38Packages.signify
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python38Packages.winsspi
- python39Packages.aiosmb
- python39Packages.certvalidator
- python39Packages.lsassy
- python39Packages.minikerberos
- python39Packages.msldap
- python39Packages.oscrypto
- python39Packages.pypykatz
- python39Packages.signify
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.winsspi

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/oscrypto/default.nix:38:3:
```
   |
38 |   meta = with lib; {
   |   ^
```

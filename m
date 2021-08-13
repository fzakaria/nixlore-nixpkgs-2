From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-synapse-spark: 0.5.0 -> 0.6.0
Date: Fri, 13 Aug 2021 22:52:18 +0000
Message-ID: <133779.c898757885@nixpkgs.nixlore.dev>
In-Reply-To: <133779@nixpkgs.nixlore.dev>
References: <133779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133779#issuecomment-898757885
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133779` at b46f10ec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-synapse-spark
- python39Packages.azure-synapse-spark

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-synapse-spark/default.nix:26:0:
```
   |
26 |     description = "Azure python SDK";
   | ^
```
--------

Result of `nixpkgs-review pr 133779` at b46f10ec run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-synapse-spark
- python39Packages.azure-synapse-spark

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-synapse-spark/default.nix:26:0:
```
   |
26 |     description = "Azure python SDK";
   | ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.azure-synapse-accesscontrol: 0.6.0 -> 0.7.0
Date: Fri, 13 Aug 2021 17:07:01 +0000
Message-ID: <133742.c898601975@nixpkgs.nixlore.dev>
In-Reply-To: <133742@nixpkgs.nixlore.dev>
References: <133742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133742#issuecomment-898601975
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133742` at 283e7176 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-synapse-accesscontrol
- python39Packages.azure-synapse-accesscontrol

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-synapse-accesscontrol/default.nix:26:0:
```
   |
26 |     description = "Azure python SDK";
   | ^
```
--------

Result of `nixpkgs-review pr 133742` at 283e7176 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-synapse-accesscontrol
- python39Packages.azure-synapse-accesscontrol

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-synapse-accesscontrol/default.nix:26:0:
```
   |
26 |     description = "Azure python SDK";
   | ^
```

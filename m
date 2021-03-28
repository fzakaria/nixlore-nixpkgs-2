From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.labmath: init at 1.2.0
Date: Sun, 28 Mar 2021 13:21:44 +0000
Message-ID: <117882.c808896452@nixpkgs.nixlore.dev>
In-Reply-To: <117882@nixpkgs.nixlore.dev>
References: <117882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117882#issuecomment-808896452
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117882` at 6c912144 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.labmath
- python39Packages.labmath

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/labmath/default.nix:20:0:
```
   |
20 |     description = "Module for basic math in the general vicinity of computational number theory";
   | ^
```
--------

Result of `nixpkgs-review pr 117882` at 6c912144 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.labmath
- python39Packages.labmath

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/labmath/default.nix:20:0:
```
   |
20 |     description = "Module for basic math in the general vicinity of computational number theory";
   | ^
```

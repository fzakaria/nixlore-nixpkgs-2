From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.woodblock: init at 0.1.7
Date: Tue, 20 Apr 2021 23:29:00 +0000
Message-ID: <120003.c823665294@nixpkgs.nixlore.dev>
In-Reply-To: <120003@nixpkgs.nixlore.dev>
References: <120003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120003#issuecomment-823665294
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120003` at d862230a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.multimethod
- python38Packages.woodblock
- python39Packages.multimethod
- python39Packages.woodblock

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/multimethod/default.nix:22:0:
```
   |
22 |     description = "Multiple argument dispatching";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/woodblock/default.nix:24:0:
```
   |
24 |     description = "A framework to generate file carving test data";
   | ^
```
--------

Result of `nixpkgs-review pr 120003` at d862230a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.multimethod
- python38Packages.woodblock
- python39Packages.multimethod
- python39Packages.woodblock

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/multimethod/default.nix:22:0:
```
   |
22 |     description = "Multiple argument dispatching";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/woodblock/default.nix:24:0:
```
   |
24 |     description = "A framework to generate file carving test data";
   | ^
```

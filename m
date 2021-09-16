From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.me-cleaner: move to python-modules
Date: Thu, 16 Sep 2021 22:47:16 +0000
Message-ID: <138176.c921311260@nixpkgs.nixlore.dev>
In-Reply-To: <138176@nixpkgs.nixlore.dev>
References: <138176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138176#issuecomment-921311260
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138176` at 35992a1a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.me_cleaner
- python39Packages.me_cleaner

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/me_cleaner/default.nix:27:0:
```
   |
27 |     description = "Tool for partial deblobbing of Intel ME/TXE firmware images";
   | ^
```
--------

Result of `nixpkgs-review pr 138176` at 35992a1a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.me_cleaner
- python39Packages.me_cleaner

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/me_cleaner/default.nix:27:0:
```
   |
27 |     description = "Tool for partial deblobbing of Intel ME/TXE firmware images";
   | ^
```

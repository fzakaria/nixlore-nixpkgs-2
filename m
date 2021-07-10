From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.quart: init at 0.15.1
Date: Sat, 10 Jul 2021 18:46:45 +0000
Message-ID: <129864.c877685414@nixpkgs.nixlore.dev>
In-Reply-To: <129864@nixpkgs.nixlore.dev>
References: <129864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129864#issuecomment-877685414
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129864` at 3d25a258 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.quart
- python39Packages.quart

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/quart/default.nix:53:0:
```
   |
53 |     description = "An asyncio reimplementation of the popular Flask microframework API";
   | ^
```
--------

Result of `nixpkgs-review pr 129864` at 3d25a258 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.quart
- python39Packages.quart

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/quart/default.nix:53:0:
```
   |
53 |     description = "An asyncio reimplementation of the popular Flask microframework API";
   | ^
```

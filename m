From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-pidfile: init at 3.0.0
Date: Sun, 04 Jul 2021 22:57:19 +0000
Message-ID: <129272.c873678590@nixpkgs.nixlore.dev>
In-Reply-To: <129272@nixpkgs.nixlore.dev>
References: <129272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129272#issuecomment-873678590
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129272` at 1bbfba96 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.python-pidfile
- python39Packages.python-pidfile

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/python-pidfile/default.nix:24:0:
```
   |
24 |     description = "Python context manager for managing pid files";
   | ^
```
--------

Result of `nixpkgs-review pr 129272` at 1bbfba96 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.python-pidfile
- python39Packages.python-pidfile

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/python-pidfile/default.nix:24:0:
```
   |
24 |     description = "Python context manager for managing pid files";
   | ^
```

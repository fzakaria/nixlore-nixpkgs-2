From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OMPython: OpenModelica interface for Python
Date: Mon, 26 Jul 2021 17:25:14 +0000
Message-ID: <131504.c886888830@nixpkgs.nixlore.dev>
In-Reply-To: <131504@nixpkgs.nixlore.dev>
References: <131504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131504#issuecomment-886888830
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131504` at cb80c167 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.ompython
- python39Packages.ompython

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/ompython/default.nix:25:0:
```
   |
25 |     description = "OpenModelica Python interface that uses ZeroMQ";
   | ^
```
--------

Result of `nixpkgs-review pr 131504` at cb80c167 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.ompython
- python39Packages.ompython

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/ompython/default.nix:25:0:
```
   |
25 |     description = "OpenModelica Python interface that uses ZeroMQ";
   | ^
```

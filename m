From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.logica: init at 1.3.13
Date: Sun, 02 May 2021 04:26:24 +0000
Message-ID: <121469.c830737940@nixpkgs.nixlore.dev>
In-Reply-To: <121469@nixpkgs.nixlore.dev>
References: <121469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121469#issuecomment-830737940
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121469` at 4d5a9089 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.logica
- python39Packages.logica

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/logica/default.nix:21:0:
```
   |
21 |     description = "A logic programming language that compiles to StandardSQL and runs on Google BigQuery";
   | ^
```
--------

Result of `nixpkgs-review pr 121469` at 4d5a9089 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.logica
- python39Packages.logica

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/logica/default.nix:21:0:
```
   |
21 |     description = "A logic programming language that compiles to StandardSQL and runs on Google BigQuery";
   | ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sphinx-serve: init at 1.0.1
Date: Wed, 21 Apr 2021 11:08:08 +0000
Message-ID: <120045.c823977296@nixpkgs.nixlore.dev>
In-Reply-To: <120045@nixpkgs.nixlore.dev>
References: <120045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120045#issuecomment-823977296
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120045` at c5c9e0e7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.sphinx-serve
- python39Packages.sphinx-serve

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/sphinx-serve/default.nix:13:0:
```
   |
13 |     description = "Spawns a simple HTTP server to preview your sphinx documents";
   | ^
```
--------

Result of `nixpkgs-review pr 120045` at c5c9e0e7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.sphinx-serve
- python39Packages.sphinx-serve

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/sphinx-serve/default.nix:13:0:
```
   |
13 |     description = "Spawns a simple HTTP server to preview your sphinx documents";
   | ^
```

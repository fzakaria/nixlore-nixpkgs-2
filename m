From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghp-import: 0.5.5 -> 1.1.0
Date: Mon, 26 Apr 2021 22:43:49 +0000
Message-ID: <120794.c827188805@nixpkgs.nixlore.dev>
In-Reply-To: <120794@nixpkgs.nixlore.dev>
References: <120794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120794#issuecomment-827188805
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120794` at 38c3e6a9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ghp-import (python38Packages.ghp-import)
- python39Packages.ghp-import

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/ghp-import/default.nix:21:0:
```
   |
21 |     description = "Copy your docs directly to the gh-pages branch";
   | ^
```
--------

Result of `nixpkgs-review pr 120794` at 38c3e6a9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ghp-import (python38Packages.ghp-import)
- python39Packages.ghp-import

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/ghp-import/default.nix:21:0:
```
   |
21 |     description = "Copy your docs directly to the gh-pages branch";
   | ^
```

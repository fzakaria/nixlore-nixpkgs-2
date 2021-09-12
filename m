From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.adjusttext: init at 0.7.3
Date: Sun, 12 Sep 2021 07:45:44 +0000
Message-ID: <137462.c917577699@nixpkgs.nixlore.dev>
In-Reply-To: <137462@nixpkgs.nixlore.dev>
References: <137462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137462#issuecomment-917577699
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137462` at ef98e15e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.adjustText
- python39Packages.adjustText

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/adjustText/default.nix:24:0:
```
   |
24 |     description = "Iteratively adjust text position in matplotlib plots to minimize overlaps";
   | ^
```
--------

Result of `nixpkgs-review pr 137462` at ef98e15e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.adjustText
- python39Packages.adjustText

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/adjustText/default.nix:24:0:
```
   |
24 |     description = "Iteratively adjust text position in matplotlib plots to minimize overlaps";
   | ^
```

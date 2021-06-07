From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyathena: init at 2.3.0
Date: Mon, 07 Jun 2021 16:19:07 +0000
Message-ID: <126085.c856077558@nixpkgs.nixlore.dev>
In-Reply-To: <126085@nixpkgs.nixlore.dev>
References: <126085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126085#issuecomment-856077558
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126085` at 38eb3e72 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyathena
- python39Packages.pyathena

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyathena/default.nix:36:0:
```
   |
36 |     description = "Python DB API 2.0 (PEP 249) client for Amazon Athena";
   | ^
```
--------

Result of `nixpkgs-review pr 126085` at 38eb3e72 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyathena
- python39Packages.pyathena

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyathena/default.nix:36:0:
```
   |
36 |     description = "Python DB API 2.0 (PEP 249) client for Amazon Athena";
   | ^
```

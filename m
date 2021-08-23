From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.titlecase: 2.2.0 -> 2.3
Date: Mon, 23 Aug 2021 17:21:21 +0000
Message-ID: <135367.c903964909@nixpkgs.nixlore.dev>
In-Reply-To: <135367@nixpkgs.nixlore.dev>
References: <135367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135367#issuecomment-903964909
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135367` at a40d0232 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.titlecase
- python39Packages.titlecase

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/titlecase/default.nix:18:0:
```
   |
18 |     description = "Python Port of John Gruber's titlecase.pl";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/titlecase/default.nix:16:3:
```
   |
16 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 135367` at a40d0232 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.titlecase
- python39Packages.titlecase

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/titlecase/default.nix:18:0:
```
   |
18 |     description = "Python Port of John Gruber's titlecase.pl";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/titlecase/default.nix:16:3:
```
   |
16 |   meta = {
   |   ^
```

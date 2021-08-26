From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.premailer: 3.9.0 -> 3.10.0
Date: Thu, 26 Aug 2021 00:34:51 +0000
Message-ID: <135423.c905968202@nixpkgs.nixlore.dev>
In-Reply-To: <135423@nixpkgs.nixlore.dev>
References: <135423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135423#issuecomment-905968202
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135423` at 4ceab33f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.premailer
- python39Packages.premailer

  3 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.222s’
Near pkgs/development/python-modules/premailer/default.nix:19:0:
```
   |
19 |     description = "Turns CSS blocks into style attributes ";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/premailer/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.260s’
Near pkgs/development/python-modules/premailer/default.nix:19:0:
```
   |
19 |     description = "Turns CSS blocks into style attributes ";
   | ^
```
--------

Result of `nixpkgs-review pr 135423` at 4ceab33f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.premailer
- python39Packages.premailer

  3 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.404s’
Near pkgs/development/python-modules/premailer/default.nix:19:0:
```
   |
19 |     description = "Turns CSS blocks into style attributes ";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/premailer/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 1.124s’
Near pkgs/development/python-modules/premailer/default.nix:19:0:
```
   |
19 |     description = "Turns CSS blocks into style attributes ";
   | ^
```

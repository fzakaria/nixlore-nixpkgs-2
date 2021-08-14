From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.junos-eznc: 2.6.1 -> 2.6.2
Date: Sat, 14 Aug 2021 07:53:13 +0000
Message-ID: <133855.c898861282@nixpkgs.nixlore.dev>
In-Reply-To: <133855@nixpkgs.nixlore.dev>
References: <133855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133855#issuecomment-898861282
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133855` at a924a126 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.junos-eznc
- python39Packages.junos-eznc

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.533s’
Near pkgs/development/python-modules/junos-eznc/default.nix:45:0:
```
   |
45 |     description = "Junos 'EZ' automation for non-programmers";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.545s’
Near pkgs/development/python-modules/junos-eznc/default.nix:45:0:
```
   |
45 |     description = "Junos 'EZ' automation for non-programmers";
   | ^
```
--------

Result of `nixpkgs-review pr 133855` at a924a126 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.junos-eznc
- python39Packages.junos-eznc

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.707s’
Near pkgs/development/python-modules/junos-eznc/default.nix:45:0:
```
   |
45 |     description = "Junos 'EZ' automation for non-programmers";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.704s’
Near pkgs/development/python-modules/junos-eznc/default.nix:45:0:
```
   |
45 |     description = "Junos 'EZ' automation for non-programmers";
   | ^
```

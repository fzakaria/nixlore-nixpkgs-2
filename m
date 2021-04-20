From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.telfhash: init at unstable-2021-01-29
Date: Tue, 20 Apr 2021 22:53:36 +0000
Message-ID: <119991.c823650504@nixpkgs.nixlore.dev>
In-Reply-To: <119991@nixpkgs.nixlore.dev>
References: <119991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119991#issuecomment-823650504
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119991` at 08fbac79 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.telfhash
- python39Packages.telfhash

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.042s’
Near pkgs/development/python-modules/telfhash/default.nix:33:0:
```
   |
33 |     description = "Symbol hash for ELF files";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.041s’
Near pkgs/development/python-modules/telfhash/default.nix:33:0:
```
   |
33 |     description = "Symbol hash for ELF files";
   | ^
```
--------

Result of `nixpkgs-review pr 119991` at 08fbac79 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.telfhash
- python39Packages.telfhash

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.055s’
Near pkgs/development/python-modules/telfhash/default.nix:33:0:
```
   |
33 |     description = "Symbol hash for ELF files";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.037s’
Near pkgs/development/python-modules/telfhash/default.nix:33:0:
```
   |
33 |     description = "Symbol hash for ELF files";
   | ^
```

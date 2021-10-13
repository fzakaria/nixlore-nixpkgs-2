From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.types-protobuf: 3.17.5 -> 3.18.0
Date: Wed, 13 Oct 2021 22:53:41 +0000
Message-ID: <141579.c942777828@nixpkgs.nixlore.dev>
In-Reply-To: <141579@nixpkgs.nixlore.dev>
References: <141579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141579#issuecomment-942777828
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141579` at 6cdb8c86 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- or-tools

  6 packages built successfully:

- python38Packages.mypy-protobuf
- python38Packages.ortools
- python38Packages.types-protobuf
- python39Packages.mypy-protobuf
- python39Packages.ortools
- python39Packages.types-protobuf

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/types-protobuf/default.nix:15:0:
```
   |
15 |     description = "Typing stubs for protobuf";
   | ^
```
--------

Result of `nixpkgs-review pr 141579` at 6cdb8c86 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- or-tools

  6 packages built successfully:

- python38Packages.mypy-protobuf
- python38Packages.ortools
- python38Packages.types-protobuf
- python39Packages.mypy-protobuf
- python39Packages.ortools
- python39Packages.types-protobuf

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/types-protobuf/default.nix:15:0:
```
   |
15 |     description = "Typing stubs for protobuf";
   | ^
```

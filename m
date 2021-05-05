From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.datclasses-json: 0.5.2 -> 0.5.3
Date: Wed, 05 May 2021 18:15:18 +0000
Message-ID: <121821.c832904246@nixpkgs.nixlore.dev>
In-Reply-To: <121821@nixpkgs.nixlore.dev>
References: <121821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121821#issuecomment-832904246
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121821` at 5ced6683 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python39Packages.dataclasses-json
- python39Packages.json-schema-for-humans

  3 packages built successfully:

- json-schema-for-humans (python38Packages.json-schema-for-humans)
- python38Packages.dataclasses-json
- sublime-music

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/dataclasses-json/default.nix:25:0:
```
   |
25 |     description = "Simple API for encoding and decoding dataclasses to and from JSON";
   | ^
```
--------

Result of `nixpkgs-review pr 121821` at 5ced6683 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python39Packages.dataclasses-json
- python39Packages.json-schema-for-humans

  3 packages built successfully:

- json-schema-for-humans (python38Packages.json-schema-for-humans)
- python38Packages.dataclasses-json
- sublime-music

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/dataclasses-json/default.nix:25:0:
```
   |
25 |     description = "Simple API for encoding and decoding dataclasses to and from JSON";
   | ^
```

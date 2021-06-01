From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i-pi: init at 2.4.0
Date: Tue, 01 Jun 2021 15:40:33 +0000
Message-ID: <125238.c852228581@nixpkgs.nixlore.dev>
In-Reply-To: <125238@nixpkgs.nixlore.dev>
References: <125238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125238#issuecomment-852228581
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125238` at 0bb2f42a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- i-pi (python38Packages.i-pi)
- python39Packages.i-pi

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.001s’
Near pkgs/development/python-modules/i-pi/default.nix:35:0:
```
   |
35 |     description = "A universal force engine";
   | ^
```
--------

Result of `nixpkgs-review pr 125238` at 0bb2f42a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- i-pi (python38Packages.i-pi)
- python39Packages.i-pi

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.001s’
Near pkgs/development/python-modules/i-pi/default.nix:35:0:
```
   |
35 |     description = "A universal force engine";
   | ^
```

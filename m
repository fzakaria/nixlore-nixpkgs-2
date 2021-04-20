From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.liblzfse: init at 0.4.1
Date: Tue, 20 Apr 2021 22:53:54 +0000
Message-ID: <119990.c823650616@nixpkgs.nixlore.dev>
In-Reply-To: <119990@nixpkgs.nixlore.dev>
References: <119990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119990#issuecomment-823650616
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119990` at 931c55a8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.liblzfse
- python39Packages.liblzfse

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/liblzfse/default.nix:21:0:
```
   |
21 |     description = "Python bindings for LZFSE";
   | ^
```
--------

Result of `nixpkgs-review pr 119990` at 931c55a8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.liblzfse
- python39Packages.liblzfse

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/liblzfse/default.nix:21:0:
```
   |
21 |     description = "Python bindings for LZFSE";
   | ^
```

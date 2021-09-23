From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.r2pipe: 1.6.0 -> 1.6.2
Date: Thu, 23 Sep 2021 05:32:38 +0000
Message-ID: <139088.c925517674@nixpkgs.nixlore.dev>
In-Reply-To: <139088@nixpkgs.nixlore.dev>
References: <139088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139088#issuecomment-925517674
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139088` at cf59cee6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.r2pipe
- python39Packages.r2pipe

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/r2pipe/default.nix:45:0:
```
   |
45 |     description = "Interact with radare2";
   | ^
```
--------

Result of `nixpkgs-review pr 139088` at cf59cee6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.r2pipe
- python39Packages.r2pipe

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/r2pipe/default.nix:45:0:
```
   |
45 |     description = "Interact with radare2";
   | ^
```

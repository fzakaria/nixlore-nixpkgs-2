From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torrequest: init at 0.1.0
Date: Fri, 30 Jul 2021 18:30:55 +0000
Message-ID: <132091.c890077232@nixpkgs.nixlore.dev>
In-Reply-To: <132091@nixpkgs.nixlore.dev>
References: <132091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132091#issuecomment-890077232
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132091` at fcc4b189 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.torrequest
- python39Packages.torrequest

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/torrequest/default.nix:22:0:
```
   |
22 |     description = "Simple Python interface for HTTP(s) requests over Tor";
   | ^
```
--------

Result of `nixpkgs-review pr 132091` at fcc4b189 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.torrequest
- python39Packages.torrequest

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/torrequest/default.nix:22:0:
```
   |
22 |     description = "Simple Python interface for HTTP(s) requests over Tor";
   | ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heisenbridge: 1.1.1 -> 1.1.2
Date: Tue, 21 Sep 2021 21:16:01 +0000
Message-ID: <138841.c924390158@nixpkgs.nixlore.dev>
In-Reply-To: <138841@nixpkgs.nixlore.dev>
References: <138841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138841#issuecomment-924390158
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138841` at f661c05a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- heisenbridge

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/servers/heisenbridge/default.nix:21:0:
```
   |
21 |     description = "A bouncer-style Matrix-IRC bridge.";
   | ^
```
--------

Result of `nixpkgs-review pr 138841` at f661c05a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- heisenbridge

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/servers/heisenbridge/default.nix:21:0:
```
   |
21 |     description = "A bouncer-style Matrix-IRC bridge.";
   | ^
```

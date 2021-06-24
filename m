From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cm-rgb: 0.3.4 -> 0.3.6
Date: Thu, 24 Jun 2021 21:46:29 +0000
Message-ID: <128010.c867972577@nixpkgs.nixlore.dev>
In-Reply-To: <128010@nixpkgs.nixlore.dev>
References: <128010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128010#issuecomment-867972577
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128010` at 98182bf0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cm-rgb

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/system/cm-rgb/default.nix:46:0:
```
   |
46 |     description = "Control AMD Wraith Prism RGB LEDs";
   | ^
```
--------

Result of `nixpkgs-review pr 128010` at 98182bf0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cm-rgb

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/system/cm-rgb/default.nix:46:0:
```
   |
46 |     description = "Control AMD Wraith Prism RGB LEDs";
   | ^
```

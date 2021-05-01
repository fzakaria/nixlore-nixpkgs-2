From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophis: fix build
Date: Sat, 01 May 2021 19:46:22 +0000
Message-ID: <121424.c830684564@nixpkgs.nixlore.dev>
In-Reply-To: <121424@nixpkgs.nixlore.dev>
References: <121424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121424#issuecomment-830684564
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121424` at 92041277 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ophis

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/compilers/ophis/default.nix:18:0:
```
   |
18 |     description = "A cross-assembler for the 6502 series of microprocessors";
   | ^
```
--------

Result of `nixpkgs-review pr 121424` at 92041277 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ophis

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/compilers/ophis/default.nix:18:0:
```
   |
18 |     description = "A cross-assembler for the 6502 series of microprocessors";
   | ^
```

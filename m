From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 8.1 -> 8.2
Date: Tue, 24 Aug 2021 14:30:29 +0000
Message-ID: <135459.c904694713@nixpkgs.nixlore.dev>
In-Reply-To: <135459@nixpkgs.nixlore.dev>
References: <135459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135459#issuecomment-904694713
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135459` at e4d45e51 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- racket
- racket-minimal

  36 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
--------

Result of `nixpkgs-review pr 135459` at e4d45e51 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fluxus <https://gist.github.com/67e808f7411ac0d6803ef3e4fd9865fa>

  3 packages built successfully:

- racket
- racket-minimal
- vscode-extensions.eugleo.magic-racket

  36 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/minimal.nix:12:0:
```
   |
12 |     description = "Racket without bundled packages, such as Dr. Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:101:0:
```
    |
101 |     description = "A programmable programming language";
    | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

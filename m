From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: patching out runtime variant detection, fix #114993
Date: Sun, 04 Apr 2021 19:56:58 +0000
Message-ID: <118490.c813090859@nixpkgs.nixlore.dev>
In-Reply-To: <118490@nixpkgs.nixlore.dev>
References: <118490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118490#issuecomment-813090859
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118490` at b6544d6e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- racket
- racket-minimal

  15 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
--------

Result of `nixpkgs-review pr 118490` at b6544d6e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fluxus <https://gist.github.com/8266ae3d239e5ce4f89b1cd514c703ca>

  2 packages built successfully:

- racket
- racket-minimal

  15 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/uname' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/bc/src/string.c'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/lt/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file 'src/cs/c/configure'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/ChezScheme/workarea'
Near pkgs/development/interpreters/racket/default.nix:102:0:
```
    |
102 |     description = "A programmable programming language";
    | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

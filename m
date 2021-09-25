From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: fix build on bash-5
Date: Sat, 25 Sep 2021 08:30:54 +0000
Message-ID: <139392.c927088145@nixpkgs.nixlore.dev>
In-Reply-To: <139392@nixpkgs.nixlore.dev>
References: <139392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139392#issuecomment-927088145
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139392` at bb068499 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mop

  11 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './LICENSE'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './sorter.go'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/go-packages/generic/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './cnn_market.go'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './CHANGELOG'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './yahoo_quotes.go'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './.gitignore'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './README.md'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './Makefile'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './profile.go'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './layout.go'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
--------

Result of `nixpkgs-review pr 139392` at bb068499 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mop

  11 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './LICENSE'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './Makefile'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './CHANGELOG'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/go-packages/generic/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './yahoo_quotes.go'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './sorter.go'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './cnn_market.go'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './README.md'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './layout.go'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './.gitignore'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'michaeldv/termbox-go' doesn't match anything in file './profile.go'
Near pkgs/applications/misc/mop/default.nix:30:0:
```
   |
30 |     description = "Simple stock tracker implemented in go";
   | ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclap: 1.2.3 -> 1.2.4
Date: Sat, 21 Aug 2021 19:20:56 +0000
Message-ID: <134877.c903164297@nixpkgs.nixlore.dev>
In-Reply-To: <134877@nixpkgs.nixlore.dev>
References: <134877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134877#issuecomment-903164297
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134877` at b0d44b3f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tclap

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/tclap/default.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 134877` at b0d44b3f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tclap

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/tclap/default.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```

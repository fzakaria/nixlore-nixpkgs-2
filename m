From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.node-semver: 0.7.0 -> 0.8.1
Date: Wed, 15 Sep 2021 12:26:54 +0000
Message-ID: <138002.c919973981@nixpkgs.nixlore.dev>
In-Reply-To: <138002@nixpkgs.nixlore.dev>
References: <138002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138002#issuecomment-919973981
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138002` at 88531b67 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.node-semver
- python39Packages.node-semver

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/node-semver/default.nix:14:3:
```
   |
14 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 138002` at 88531b67 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.node-semver
- python39Packages.node-semver

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/node-semver/default.nix:14:3:
```
   |
14 |   meta = with lib; {
   |   ^
```

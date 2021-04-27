From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pgspecial: add configobj to checkInputs
Date: Tue, 27 Apr 2021 23:28:02 +0000
Message-ID: <120949.c828016529@nixpkgs.nixlore.dev>
In-Reply-To: <120949@nixpkgs.nixlore.dev>
References: <120949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120949#issuecomment-828016529
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120949` at b6583065 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- pgcli (python38Packages.pgcli)
- python38Packages.pgspecial
- python39Packages.pgcli
- python39Packages.pgspecial

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pgspecial/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 120949` at b6583065 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- pgcli (python38Packages.pgcli)
- python38Packages.pgspecial
- python39Packages.pgcli
- python39Packages.pgspecial

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pgspecial/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pyglet: 1.5.19 -> 1.5.20
Date: Thu, 09 Sep 2021 16:46:07 +0000
Message-ID: <137182.c916265441@nixpkgs.nixlore.dev>
In-Reply-To: <137182@nixpkgs.nixlore.dev>
References: <137182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137182#issuecomment-916265441
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137182` at 15e5e83b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- printrun
- python38Packages.moderngl-window
- python38Packages.pyglet
- python38Packages.pytmx
- python39Packages.moderngl-window
- python39Packages.pyglet
- python39Packages.pytmx

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyglet/default.nix:105:3:
```
    |
105 |   meta = with lib; {
    |   ^
```
--------

Result of `nixpkgs-review pr 137182` at 15e5e83b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- printrun
- python38Packages.moderngl-window
- python38Packages.pyglet
- python38Packages.pytmx
- python39Packages.moderngl-window
- python39Packages.pyglet
- python39Packages.pytmx

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyglet/default.nix:105:3:
```
    |
105 |   meta = with lib; {
    |   ^
```

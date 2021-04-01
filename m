From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinx_rtd_theme: 0.4.3 -> 0.5.1
Date: Thu, 01 Apr 2021 00:55:24 +0000
Message-ID: <118180.c811561859@nixpkgs.nixlore.dev>
In-Reply-To: <118180@nixpkgs.nixlore.dev>
References: <118180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118180#issuecomment-811561859
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118180` at 78424296 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- python38Packages.imantics
- python38Packages.soco
- python38Packages.sphinx_rtd_theme
- vyper (python38Packages.vyper)
- python39Packages.imantics
- python39Packages.soco
- python39Packages.sphinx_rtd_theme
- python39Packages.vyper

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sphinx_rtd_theme/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 118180` at 78424296 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- python38Packages.imantics
- python38Packages.soco
- python38Packages.sphinx_rtd_theme
- vyper (python38Packages.vyper)
- python39Packages.imantics
- python39Packages.soco
- python39Packages.sphinx_rtd_theme
- python39Packages.vyper

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sphinx_rtd_theme/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```

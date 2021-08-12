From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: 3.0.1 -> 4.1.0, pythonPackages.docopt-ng: init at 0.7.2
Date: Thu, 12 Aug 2021 17:40:40 +0000
Message-ID: <133635.c897833337@nixpkgs.nixlore.dev>
In-Reply-To: <133635@nixpkgs.nixlore.dev>
References: <133635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133635#issuecomment-897833337
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133635` at ff988372 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- nixos-install-tools
- python38Packages.docopt-ng
- python38Packages.staticjinja
- python39Packages.docopt-ng
- staticjinja (python39Packages.staticjinja)

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/docopt-ng/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 133635` at ff988372 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- nixos-install-tools
- python38Packages.docopt-ng
- python38Packages.staticjinja
- python39Packages.docopt-ng
- staticjinja (python39Packages.staticjinja)

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/docopt-ng/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.editorconfig: 0.12.2 -> 0.12.3
Date: Sat, 03 Jul 2021 04:57:45 +0000
Message-ID: <129050.c873346142@nixpkgs.nixlore.dev>
In-Reply-To: <129050@nixpkgs.nixlore.dev>
References: <129050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129050#issuecomment-873346142
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129050` at 88f21d57 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- diffoscopeMinimal
- python38Packages.editorconfig
- python38Packages.jsbeautifier
- python39Packages.editorconfig
- python39Packages.jsbeautifier

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/editorconfig/default.nix:36:5:
```
   |
36 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 129050` at 88f21d57 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- diffoscope
- diffoscopeMinimal
- python38Packages.editorconfig
- python38Packages.jsbeautifier
- python39Packages.editorconfig
- python39Packages.jsbeautifier

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/editorconfig/default.nix:36:5:
```
   |
36 |     maintainers = with maintainers; [ ];
   |     ^
```

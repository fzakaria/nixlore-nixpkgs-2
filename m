From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] staticjinja: 2.0.0 -> 2.0.1
Date: Thu, 10 Jun 2021 09:18:36 +0000
Message-ID: <126459.c858459139@nixpkgs.nixlore.dev>
In-Reply-To: <126459@nixpkgs.nixlore.dev>
References: <126459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126459#issuecomment-858459139
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126459` at 24a47a2d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- staticjinja (python38Packages.staticjinja)
- python39Packages.staticjinja

  1 suggestion:

- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/staticjinja/default.nix:5:3:
```
  |
5 | , isPy27
  |   ^
```
--------

Result of `nixpkgs-review pr 126459` at 24a47a2d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- staticjinja (python38Packages.staticjinja)
- python39Packages.staticjinja

  1 suggestion:

- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/staticjinja/default.nix:5:3:
```
  |
5 | , isPy27
  |   ^
```

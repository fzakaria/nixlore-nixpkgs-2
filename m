From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp-swagger: 1.0.5 -> 1.0.15
Date: Fri, 10 Sep 2021 17:47:43 +0000
Message-ID: <137271.c917093663@nixpkgs.nixlore.dev>
In-Reply-To: <137271@nixpkgs.nixlore.dev>
References: <137271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137271#issuecomment-917093663
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137271` at f70daafe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.aiohttp-swagger
- python38Packages.connexion
- python39Packages.aiohttp-swagger
- python39Packages.connexion

  1 suggestion:

- warning: unused-argument

Unused argument: `flake8`.
Near pkgs/development/python-modules/aiohttp-swagger/default.nix:5:3:
```
  |
5 | , flake8
  |   ^
```
--------

Result of `nixpkgs-review pr 137271` at 190a9065 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.aiohttp-swagger
- python38Packages.connexion
- python39Packages.aiohttp-swagger
- python39Packages.connexion

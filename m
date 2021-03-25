From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.executing: 0.4.3 -> 0.5.4
Date: Thu, 25 Mar 2021 23:55:36 +0000
Message-ID: <117627.c807762867@nixpkgs.nixlore.dev>
In-Reply-To: <117627@nixpkgs.nixlore.dev>
References: <117627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117627#issuecomment-807762867
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117627` at 1b607229 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.executing
- python38Packages.icecream
- python38Packages.stack-data
- python39Packages.executing
- python39Packages.icecream
- python39Packages.stack-data

  1 suggestion:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/executing/default.nix:4:3:
```
  |
4 | , pytest
  |   ^
```
--------

Result of `nixpkgs-review pr 117627` at 1b607229 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.executing
- python38Packages.icecream
- python38Packages.stack-data
- python39Packages.executing
- python39Packages.icecream
- python39Packages.stack-data

  1 suggestion:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/executing/default.nix:4:3:
```
  |
4 | , pytest
  |   ^
```

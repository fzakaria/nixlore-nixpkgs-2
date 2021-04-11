From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycomfoconnect: init at 0.4
Date: Sun, 11 Apr 2021 14:00:14 +0000
Message-ID: <119126.c817312517@nixpkgs.nixlore.dev>
In-Reply-To: <119126@nixpkgs.nixlore.dev>
References: <119126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119126#issuecomment-817312517
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119126` at e9a0be70 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.pycomfoconnect
- python39Packages.pycomfoconnect

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pycomfoconnect/default.nix:5:3:
```
  |
5 | , pytestCheckHook
  |   ^
```
--------

Result of `nixpkgs-review pr 119126` at e9a0be70 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.pycomfoconnect
- python39Packages.pycomfoconnect

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pycomfoconnect/default.nix:5:3:
```
  |
5 | , pytestCheckHook
  |   ^
```

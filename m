From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gigalixir: init 1.2.3
Date: Thu, 23 Sep 2021 19:44:16 +0000
Message-ID: <139212.c926103008@nixpkgs.nixlore.dev>
In-Reply-To: <139212@nixpkgs.nixlore.dev>
References: <139212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139212#issuecomment-926103008
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139212` at 8db8243f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- gigalixir (python39Packages.gigalixir)
- python38Packages.gigalixir
- python38Packages.rollbar
- python39Packages.rollbar

  1 suggestion:

- warning: unused-argument

Unused argument: `enum-compat`.
Near pkgs/development/python-modules/rollbar/default.nix:4:3:
```
  |
4 | , enum-compat
  |   ^
```
--------

Result of `nixpkgs-review pr 139212` at 7d1f8f16 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- gigalixir (python39Packages.gigalixir)
- python38Packages.gigalixir
- python38Packages.rollbar
- python39Packages.rollbar

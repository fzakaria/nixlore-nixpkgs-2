From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.teslajsonpy: 1.0.0 -> 1.0.1
Date: Wed, 13 Oct 2021 21:29:18 +0000
Message-ID: <141568.c942735542@nixpkgs.nixlore.dev>
In-Reply-To: <141568@nixpkgs.nixlore.dev>
References: <141568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141568#issuecomment-942735542
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141568` at 4245631e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.teslajsonpy
- python39Packages.teslajsonpy

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/teslajsonpy/default.nix:8:3:
```
  |
8 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 141568` at 4245631e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.teslajsonpy
- python39Packages.teslajsonpy

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/teslajsonpy/default.nix:8:3:
```
  |
8 | , fetchpatch
  |   ^
```

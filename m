From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.teslajsonpy: 1.2.0 -> 1.2.1
Date: Fri, 22 Oct 2021 23:43:17 +0000
Message-ID: <142610.c950016204@nixpkgs.nixlore.dev>
In-Reply-To: <142610@nixpkgs.nixlore.dev>
References: <142610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142610#issuecomment-950016204
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142610` at 95a0e1ce run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 142610` at 95a0e1ce run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

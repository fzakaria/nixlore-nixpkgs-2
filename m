From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.teslajsonpy: 0.19.0 -> 0.21.0
Date: Thu, 16 Sep 2021 05:47:35 +0000
Message-ID: <138100.c920597312@nixpkgs.nixlore.dev>
In-Reply-To: <138100@nixpkgs.nixlore.dev>
References: <138100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138100#issuecomment-920597312
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138100` at 7447dead run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 138100` at 7447dead run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

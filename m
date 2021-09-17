From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.scikits-odes: 2.6.1 -> 2.6.2
Date: Fri, 17 Sep 2021 13:50:07 +0000
Message-ID: <138246.c921812735@nixpkgs.nixlore.dev>
In-Reply-To: <138246@nixpkgs.nixlore.dev>
References: <138246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138246#issuecomment-921812735
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138246` at ed2eda8f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.scikits-odes
- python39Packages.scikits-odes

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/python-modules/scikits-odes/default.nix:4:3:
```
  |
4 | , fetchurl
  |   ^
```
--------

Result of `nixpkgs-review pr 138246` at ed2eda8f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.scikits-odes
- python39Packages.scikits-odes

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/python-modules/scikits-odes/default.nix:4:3:
```
  |
4 | , fetchurl
  |   ^
```

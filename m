From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datrie: 0.7.1 -> 0.8.2
Date: Sat, 03 Jul 2021 10:52:52 +0000
Message-ID: <129089.c873388097@nixpkgs.nixlore.dev>
In-Reply-To: <129089@nixpkgs.nixlore.dev>
References: <129089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129089#issuecomment-873388097
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129089` at e60c62d6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.datrie
- python39Packages.datrie
- snakemake

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/datrie/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 129089` at e60c62d6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.datrie
- python39Packages.datrie
- snakemake

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/datrie/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```

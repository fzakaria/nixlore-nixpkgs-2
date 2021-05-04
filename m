From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.labelbox: 2.5.1 -> 2.5.4
Date: Tue, 04 May 2021 11:03:35 +0000
Message-ID: <121677.c831857627@nixpkgs.nixlore.dev>
In-Reply-To: <121677@nixpkgs.nixlore.dev>
References: <121677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121677#issuecomment-831857627
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121677` at dd7bc7ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.decopatch
- python38Packages.labelbox
- python38Packages.pytest-cases
- python39Packages.decopatch
- python39Packages.labelbox
- python39Packages.pytest-cases

  1 suggestion:

- warning: unused-argument

Unused argument: `dataclasses`.
Near pkgs/development/python-modules/labelbox/default.nix:5:3:
```
  |
5 | , dataclasses
  |   ^
```
--------

Result of `nixpkgs-review pr 121677` at dd7bc7ae run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.decopatch
- python38Packages.labelbox
- python38Packages.pytest-cases
- python39Packages.decopatch
- python39Packages.labelbox
- python39Packages.pytest-cases

  1 suggestion:

- warning: unused-argument

Unused argument: `dataclasses`.
Near pkgs/development/python-modules/labelbox/default.nix:5:3:
```
  |
5 | , dataclasses
  |   ^
```

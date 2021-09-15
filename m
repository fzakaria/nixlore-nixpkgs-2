From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-mgmt-storage: 18.0.0 -> 19.0.0
Date: Wed, 15 Sep 2021 04:47:51 +0000
Message-ID: <137961.c919696154@nixpkgs.nixlore.dev>
In-Reply-To: <137961@nixpkgs.nixlore.dev>
References: <137961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137961#issuecomment-919696154
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137961` at cb7c941b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- appdaemon
- azure-cli
- python38Packages.azure-mgmt-storage
- python39Packages.azure-mgmt-storage

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-storage/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
--------

Result of `nixpkgs-review pr 137961` at cb7c941b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- appdaemon
- azure-cli
- python38Packages.azure-mgmt-storage
- python39Packages.azure-mgmt-storage

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-storage/default.nix:4:3:
```
  |
4 | , python
  |   ^
```

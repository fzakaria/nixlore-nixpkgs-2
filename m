From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.velbus-aio: init at 2021.9.1
Date: Wed, 15 Sep 2021 15:54:32 +0000
Message-ID: <138021.c920145560@nixpkgs.nixlore.dev>
In-Reply-To: <138021@nixpkgs.nixlore.dev>
References: <138021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138021#issuecomment-920145560
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138021` at a91ecf4a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.velbus-aio
- python39Packages.velbus-aio

  1 suggestion:

- warning: unused-argument

Unused argument: `aiohttp`.
Near pkgs/development/python-modules/velbus-aio/default.nix:2:3:
```
  |
2 | , aiohttp
  |   ^
```
--------

Result of `nixpkgs-review pr 138021` at a91ecf4a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.velbus-aio
- python39Packages.velbus-aio

  1 suggestion:

- warning: unused-argument

Unused argument: `aiohttp`.
Near pkgs/development/python-modules/velbus-aio/default.nix:2:3:
```
  |
2 | , aiohttp
  |   ^
```

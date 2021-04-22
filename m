From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ondilo: init at 0.2.0
Date: Thu, 22 Apr 2021 20:42:35 +0000
Message-ID: <120258.c825171520@nixpkgs.nixlore.dev>
In-Reply-To: <120258@nixpkgs.nixlore.dev>
References: <120258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120258#issuecomment-825171520
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120258` at d3e8f283 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.ondilo
- python39Packages.ondilo

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/ondilo/default.nix:5:3:
```
  |
5 | , pytestCheckHook
  |   ^
```
--------

Result of `nixpkgs-review pr 120258` at d3e8f283 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.ondilo
- python39Packages.ondilo

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/ondilo/default.nix:5:3:
```
  |
5 | , pytestCheckHook
  |   ^
```

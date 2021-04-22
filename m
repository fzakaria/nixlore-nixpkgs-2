From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.connectedcars: init at 0.1.5
Date: Thu, 22 Apr 2021 19:46:22 +0000
Message-ID: <120252.c825137574@nixpkgs.nixlore.dev>
In-Reply-To: <120252@nixpkgs.nixlore.dev>
References: <120252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120252#issuecomment-825137574
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120252` at 0d6609d1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.connectedcars
- python39Packages.connectedcars

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/connectedcars/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
--------

Result of `nixpkgs-review pr 120252` at 0d6609d1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.connectedcars
- python39Packages.connectedcars

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/connectedcars/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```

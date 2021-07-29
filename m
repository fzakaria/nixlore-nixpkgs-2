From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brotlicffi: init at 1.0.9.2
Date: Thu, 29 Jul 2021 16:50:40 +0000
Message-ID: <131896.c889304387@nixpkgs.nixlore.dev>
In-Reply-To: <131896@nixpkgs.nixlore.dev>
References: <131896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131896#issuecomment-889304387
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131896` at 4194c0e3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.brotlicffi
- python39Packages.brotlicffi

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/brotlicffi/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
--------

Result of `nixpkgs-review pr 131896` at 7ac716fa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.brotlicffi
- python39Packages.brotlicffi

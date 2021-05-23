From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.drf-jwt: 1.19.0 -> 1.19.1
Date: Sun, 23 May 2021 09:16:08 +0000
Message-ID: <124111.c846531000@nixpkgs.nixlore.dev>
In-Reply-To: <124111@nixpkgs.nixlore.dev>
References: <124111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124111#issuecomment-846531000
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124111` at 732c405a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.drf-jwt (python38Packages.djangorestframework-jwt)
- python39Packages.drf-jwt (python39Packages.djangorestframework-jwt)

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/drf-jwt/default.nix:6:3:
```
  |
6 | , pytestCheckHook
  |   ^
```
--------

Result of `nixpkgs-review pr 124111` at ffa6f157 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.drf-jwt (python38Packages.djangorestframework-jwt)
- python39Packages.drf-jwt (python39Packages.djangorestframework-jwt)

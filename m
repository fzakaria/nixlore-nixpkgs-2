From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: 434 -> 436
Date: Sat, 24 Apr 2021 01:54:05 +0000
Message-ID: <120451.c826016124@nixpkgs.nixlore.dev>
In-Reply-To: <120451@nixpkgs.nixlore.dev>
References: <120451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120451#issuecomment-826016124
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120451` at 3f524027 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hydrus

  1 suggestion:

- warning: unused-argument

Unused argument: `qt5`.
Near pkgs/applications/graphics/hydrus/default.nix:4:3:
```
  |
4 | , qt5
  |   ^
```
--------

Result of `nixpkgs-review pr 120451` at 3f524027 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hydrus

  1 suggestion:

- warning: unused-argument

Unused argument: `qt5`.
Near pkgs/applications/graphics/hydrus/default.nix:4:3:
```
  |
4 | , qt5
  |   ^
```

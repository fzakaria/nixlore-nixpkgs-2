From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: init at 0.8.0
Date: Wed, 22 Sep 2021 13:35:20 +0000
Message-ID: <138940.c924937284@nixpkgs.nixlore.dev>
In-Reply-To: <138940@nixpkgs.nixlore.dev>
References: <138940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138940#issuecomment-924937284
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138940` at a9001915 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cambalache

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/cambalache/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
--------

Result of `nixpkgs-review pr 138940` at a9001915 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cambalache

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/cambalache/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```

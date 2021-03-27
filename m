From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monado: 0.4.1 -> 21.0.0
Date: Sat, 27 Mar 2021 17:35:23 +0000
Message-ID: <117811.c808767037@nixpkgs.nixlore.dev>
In-Reply-To: <117811@nixpkgs.nixlore.dev>
References: <117811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117811#issuecomment-808767037
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117811` at e174e32e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- monado

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/graphics/monado/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 117811` at e174e32e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- monado

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/graphics/monado/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```

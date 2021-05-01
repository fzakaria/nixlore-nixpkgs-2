From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] broot: 1.3.0 -> 1.3.1
Date: Sat, 01 May 2021 00:14:43 +0000
Message-ID: <121338.c830469827@nixpkgs.nixlore.dev>
In-Reply-To: <121338@nixpkgs.nixlore.dev>
References: <121338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121338#issuecomment-830469827
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121338` at cdd03807 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- broot

  1 suggestion:

- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/tools/misc/broot/default.nix:7:3:
```
  |
7 | , coreutils
  |   ^
```
--------

Result of `nixpkgs-review pr 121338` at cdd03807 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- broot

  1 suggestion:

- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/tools/misc/broot/default.nix:7:3:
```
  |
7 | , coreutils
  |   ^
```

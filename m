From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polylith: 0.1.0-alpha9 -> 0.2.12-alpha
Date: Sat, 25 Sep 2021 18:57:37 +0000
Message-ID: <139463.c927168123@nixpkgs.nixlore.dev>
In-Reply-To: <139463@nixpkgs.nixlore.dev>
References: <139463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139463#issuecomment-927168123
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139463` at 2339ab84 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- polylith

  1 suggestion:

- warning: unused-argument

Unused argument: `nix-update-script`.
Near pkgs/development/tools/misc/polylith/default.nix:5:3:
```
  |
5 | , nix-update-script
  |   ^
```
--------

Result of `nixpkgs-review pr 139463` at 55ca7d03 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- polylith

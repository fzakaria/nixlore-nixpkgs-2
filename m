From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zd1211-firmware: less fixed-output derivation
Date: Sat, 14 Aug 2021 22:36:21 +0000
Message-ID: <133920.c898966845@nixpkgs.nixlore.dev>
In-Reply-To: <133920@nixpkgs.nixlore.dev>
References: <133920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133920#issuecomment-898966845
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133920` at 523cf0d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zd1211fw

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/firmware/zd1211/default.nix:24:3:
```
   |
24 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 133920` at 523cf0d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zd1211fw

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/firmware/zd1211/default.nix:24:3:
```
   |
24 |   meta = {
   |   ^
```

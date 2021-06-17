From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmp: 4.4.1 -> 4.5.0
Date: Thu, 17 Jun 2021 01:50:16 +0000
Message-ID: <127097.c862851909@nixpkgs.nixlore.dev>
In-Reply-To: <127097@nixpkgs.nixlore.dev>
References: <127097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127097#issuecomment-862851909
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127097` at 34fa2109 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- easyrpg-player
- libxmp
- xmp

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libxmp/default.nix:6:3:
```
  |
6 |   meta = with lib; {
  |   ^
```
--------

Result of `nixpkgs-review pr 127097` at 34fa2109 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- easyrpg-player
- libxmp
- xmp

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libxmp/default.nix:6:3:
```
  |
6 |   meta = with lib; {
  |   ^
```

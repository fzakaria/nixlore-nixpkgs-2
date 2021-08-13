From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.WSME: 0.10.1 -> 0.11.0
Date: Fri, 13 Aug 2021 06:44:21 +0000
Message-ID: <133705.c898229776@nixpkgs.nixlore.dev>
In-Reply-To: <133705@nixpkgs.nixlore.dev>
References: <133705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133705#issuecomment-898229776
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133705` at 28ea2185 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- python38Packages.WSME

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/WSME/default.nix:61:3:
```
   |
61 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 133705` at 28ea2185 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- python38Packages.WSME

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/WSME/default.nix:61:3:
```
   |
61 |   meta = with lib; {
   |   ^
```

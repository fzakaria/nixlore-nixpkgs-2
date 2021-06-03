From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: 0.1.2.0 -> 0.1.3.0
Date: Thu, 03 Jun 2021 21:25:41 +0000
Message-ID: <125563.c854191157@nixpkgs.nixlore.dev>
In-Reply-To: <125563@nixpkgs.nixlore.dev>
References: <125563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125563#issuecomment-854191157
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125563` at c8f09c28 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- arion
- haskellPackages.arion-compose

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:646:3:
```
    |
646 |   meta = { inherit homepage license platforms; }
    |   ^
```
--------

Result of `nixpkgs-review pr 125563` at c8f09c28 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- arion
- haskellPackages.arion-compose

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:646:3:
```
    |
646 |   meta = { inherit homepage license platforms; }
    |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse-graphblas: 4.0.3 -> 5.1.5
Date: Wed, 18 Aug 2021 19:43:56 +0000
Message-ID: <134597.c901381965@nixpkgs.nixlore.dev>
In-Reply-To: <134597@nixpkgs.nixlore.dev>
References: <134597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134597#issuecomment-901381965
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134597` at 6cf9456b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- suitesparse-graphblas

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/science/math/suitesparse-graphblas/default.nix:29:5:
```
   |
29 |     maintainers = with maintainers; [];
   |     ^
```
--------

Result of `nixpkgs-review pr 134597` at 6cf9456b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- suitesparse-graphblas

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/science/math/suitesparse-graphblas/default.nix:29:5:
```
   |
29 |     maintainers = with maintainers; [];
   |     ^
```

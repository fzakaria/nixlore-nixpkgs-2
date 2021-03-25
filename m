From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 5.10 -> 5.11
Date: Thu, 25 Mar 2021 20:43:22 +0000
Message-ID: <117612.c807451282@nixpkgs.nixlore.dev>
In-Reply-To: <117612@nixpkgs.nixlore.dev>
References: <117612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117612#issuecomment-807451282
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117612` at 95e01742 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- man-pages

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/documentation/man-pages/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 117612` at 95e01742 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- man-pages

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/documentation/man-pages/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```

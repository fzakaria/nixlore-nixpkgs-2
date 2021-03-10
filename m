From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonist: 0.3.0 -> 0.4.1
Date: Wed, 10 Mar 2021 01:13:05 +0000
Message-ID: <115661.c794692461@nixpkgs.nixlore.dev>
In-Reply-To: <115661@nixpkgs.nixlore.dev>
References: <115661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115661#issuecomment-794692461
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115661` at 6dea1d8b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- harmonist <https://gist.github.com/d4d0435c0f02a1b9f2890b209eb97f96>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/games/harmonist/default.nix:32:5:
```
   |
32 |     maintainers = with maintainers; [];
   |     ^
```
--------

Result of `nixpkgs-review pr 115661` at 6dea1d8b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- harmonist <https://gist.github.com/8fea836a03c7fa2156e45cc30b118aac>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/games/harmonist/default.nix:32:5:
```
   |
32 |     maintainers = with maintainers; [];
   |     ^
```

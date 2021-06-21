From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byacc: 20210520 -> 20210619
Date: Mon, 21 Jun 2021 06:20:12 +0000
Message-ID: <127571.c864760725@nixpkgs.nixlore.dev>
In-Reply-To: <127571@nixpkgs.nixlore.dev>
References: <127571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127571#issuecomment-864760725
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127571` at bc69b16f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- byacc
- zmap

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/parsing/byacc/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 127571` at bc69b16f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- byacc
- zmap

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/parsing/byacc/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```

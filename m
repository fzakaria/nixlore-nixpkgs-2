From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] byacc: 20210802 -> 20210808
Date: Tue, 10 Aug 2021 02:33:28 +0000
Message-ID: <133314.c895681667@nixpkgs.nixlore.dev>
In-Reply-To: <133314@nixpkgs.nixlore.dev>
References: <133314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133314#issuecomment-895681667
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133314` at 38601434 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 133314` at 38601434 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

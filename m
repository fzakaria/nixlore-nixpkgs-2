From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cproto: 4.7r -> 4.7s
Date: Mon, 22 Mar 2021 22:08:46 +0000
Message-ID: <117288.c804428097@nixpkgs.nixlore.dev>
In-Reply-To: <117288@nixpkgs.nixlore.dev>
References: <117288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117288#issuecomment-804428097
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117288` at c4611754 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cproto

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/misc/cproto/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 117288` at c4611754 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cproto

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/misc/cproto/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```

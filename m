From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] socket_wrapper: 1.2.5 -> 1.3.3
Date: Tue, 14 Sep 2021 07:22:49 +0000
Message-ID: <137755.c918882265@nixpkgs.nixlore.dev>
In-Reply-To: <137755@nixpkgs.nixlore.dev>
References: <137755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137755#issuecomment-918882265
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137755` at 2ada84ac run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- socket_wrapper

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/socket_wrapper/default.nix:13:3:
```
   |
13 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 137755` at 2ada84ac run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- socket_wrapper

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/socket_wrapper/default.nix:13:3:
```
   |
13 |   meta = with lib; {
   |   ^
```

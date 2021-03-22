From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umurmur: 0.2.19 -> 0.2.20
Date: Mon, 22 Mar 2021 18:40:06 +0000
Message-ID: <117253.c804301906@nixpkgs.nixlore.dev>
In-Reply-To: <117253@nixpkgs.nixlore.dev>
References: <117253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117253#issuecomment-804301906
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117253` at 5875587c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- umurmur

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/umurmur/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 117253` at 5875587c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- umurmur

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/umurmur/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```

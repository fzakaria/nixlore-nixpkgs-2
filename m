From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svd2rust: 0.14.0 -> 0.17.0
Date: Thu, 29 Apr 2021 01:44:37 +0000
Message-ID: <121102.c828888246@nixpkgs.nixlore.dev>
In-Reply-To: <121102@nixpkgs.nixlore.dev>
References: <121102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121102#issuecomment-828888246
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121102` at 742dcc62 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- svd2rust

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/build-support/rust/default.nix:144:3:
```
    |
144 |   meta = {
    |   ^
```
--------

Result of `nixpkgs-review pr 121102` at 742dcc62 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- svd2rust

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/build-support/rust/default.nix:144:3:
```
    |
144 |   meta = {
    |   ^
```

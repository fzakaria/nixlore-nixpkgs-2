From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcsfuse: 0.35.0 -> 0.35.1
Date: Tue, 08 Jun 2021 03:50:03 +0000
Message-ID: <126149.c856416624@nixpkgs.nixlore.dev>
In-Reply-To: <126149@nixpkgs.nixlore.dev>
References: <126149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126149#issuecomment-856416624
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126149` at ee63aff6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gcsfuse

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/gcsfuse/default.nix:30:5:
```
   |
30 |     maintainers = [];
   |     ^
```
--------

Result of `nixpkgs-review pr 126149` at ee63aff6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gcsfuse

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/gcsfuse/default.nix:30:5:
```
   |
30 |     maintainers = [];
   |     ^
```

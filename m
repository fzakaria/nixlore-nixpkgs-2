From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcsfuse: 0.35.1 -> 0.36.0
Date: Sat, 07 Aug 2021 08:42:17 +0000
Message-ID: <132986.c894625835@nixpkgs.nixlore.dev>
In-Reply-To: <132986@nixpkgs.nixlore.dev>
References: <132986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132986#issuecomment-894625835
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132986` at c2a33522 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 132986` at c2a33522 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

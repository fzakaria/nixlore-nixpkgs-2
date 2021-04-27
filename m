From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcsfuse: 0.34.1 -> 0.35.0
Date: Tue, 27 Apr 2021 22:36:41 +0000
Message-ID: <120945.c827990204@nixpkgs.nixlore.dev>
In-Reply-To: <120945@nixpkgs.nixlore.dev>
References: <120945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120945#issuecomment-827990204
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120945` at 91b89c33 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 120945` at 91b89c33 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khard: add setuptools_scm dependency
Date: Fri, 02 Apr 2021 16:15:25 +0000
Message-ID: <118332.c812597850@nixpkgs.nixlore.dev>
In-Reply-To: <118332@nixpkgs.nixlore.dev>
References: <118332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118332#issuecomment-812597850
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118332` at 87bde707 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- khard

  1 suggestion:

- warning: unused-argument

Unused argument: `glibcLocales`.
Near pkgs/applications/misc/khard/default.nix:1:8:
```
  |
1 | { lib, glibcLocales, python3 }:
  |        ^
```
--------

Result of `nixpkgs-review pr 118332` at 351797dd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- khard

  1 suggestion:

- warning: unused-argument

Unused argument: `glibcLocales`.
Near pkgs/applications/misc/khard/default.nix:1:8:
```
  |
1 | { lib, glibcLocales, python3 }:
  |        ^
```

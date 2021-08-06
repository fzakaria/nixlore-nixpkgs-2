From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_teensy-loader-cli:_2.1.20191110_=E2=86=92_2.1+u?= =?utf-8?q?nstable=3D2021-04-10?=
Date: Fri, 06 Aug 2021 17:28:13 +0000
Message-ID: <132913.c894407718@nixpkgs.nixlore.dev>
In-Reply-To: <132913@nixpkgs.nixlore.dev>
References: <132913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132913#issuecomment-894407718
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132913` at fceabc3a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- teensy-loader-cli

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/misc/teensy-loader-cli/default.nix:40:3:
```
   |
40 |   meta = with lib; {
   |   ^
```

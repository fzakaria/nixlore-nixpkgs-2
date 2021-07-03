From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fabulous: 0.3.0 -> 0.4.0
Date: Sat, 03 Jul 2021 05:04:34 +0000
Message-ID: <129033.c873346908@nixpkgs.nixlore.dev>
In-Reply-To: <129033@nixpkgs.nixlore.dev>
References: <129033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129033#issuecomment-873346908
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129033` at 73e9987d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- paperwork
- python38Packages.fabulous
- python38Packages.paperwork-shell
- python39Packages.fabulous
- python39Packages.paperwork-shell

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/fabulous/default.nix:20:5:
```
   |
20 |     ./relative_import.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 129033` at 73e9987d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- paperwork
- python38Packages.fabulous
- python38Packages.paperwork-shell
- python39Packages.fabulous
- python39Packages.paperwork-shell

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/fabulous/default.nix:20:5:
```
   |
20 |     ./relative_import.patch
   |     ^
```

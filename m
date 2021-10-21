From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.vispy: 0.9.0 -> 0.9.1
Date: Thu, 21 Oct 2021 07:35:16 +0000
Message-ID: <142446.c948338813@nixpkgs.nixlore.dev>
In-Reply-To: <142446@nixpkgs.nixlore.dev>
References: <142446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142446#issuecomment-948338813
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142446` at 977266b8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.vispy
- python39Packages.vispy

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/vispy/default.nix:27:5:
```
   |
27 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 142446` at 977266b8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.vispy
- python39Packages.vispy

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/vispy/default.nix:27:5:
```
   |
27 |     (substituteAll {
   |     ^
```

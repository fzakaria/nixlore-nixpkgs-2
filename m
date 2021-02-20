From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teslajsonpy: fix tests
Date: Sat, 20 Feb 2021 00:25:06 +0000
Message-ID: <113736.c782474474@nixpkgs.nixlore.dev>
In-Reply-To: <113736@nixpkgs.nixlore.dev>
References: <113736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113736#issuecomment-782474474
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113736` at eb53531b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python37Packages.teslajsonpy <https://gist.github.com/cfc0b01756eda09ac97f62495a6da451>
- python38Packages.teslajsonpy <https://gist.github.com/106dafb9bc439ff13151fad30217df1e>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/teslajsonpy/default.nix:25:5:
```
   |
25 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 113736` at eb53531b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python37Packages.teslajsonpy <https://gist.github.com/f92359b8083e000939d4240f923666c7>
- python38Packages.teslajsonpy <https://gist.github.com/5e09ae91dacab6b317c9d67a63ff2fd7>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/teslajsonpy/default.nix:25:5:
```
   |
25 |     (fetchpatch {
   |     ^
```

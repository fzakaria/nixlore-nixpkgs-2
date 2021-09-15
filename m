From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypandoc: 1.6.3 -> 1.6.4
Date: Wed, 15 Sep 2021 04:40:02 +0000
Message-ID: <137892.c919693833@nixpkgs.nixlore.dev>
In-Reply-To: <137892@nixpkgs.nixlore.dev>
References: <137892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137892#issuecomment-919693833
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137892` at b45c7d1d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- apostrophe
- python38Packages.pypandoc
- python39Packages.pypandoc

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pypandoc/default.nix:17:5:
```
   |
17 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pypandoc/default.nix:22:5:
```
   |
22 |     ./skip-tests.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 137892` at b45c7d1d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- apostrophe
- python38Packages.pypandoc
- python39Packages.pypandoc

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pypandoc/default.nix:17:5:
```
   |
17 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pypandoc/default.nix:22:5:
```
   |
22 |     ./skip-tests.patch
   |     ^
```

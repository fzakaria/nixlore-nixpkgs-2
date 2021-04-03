From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aqualogic: 2.5 -> 2.6
Date: Sat, 03 Apr 2021 22:32:18 +0000
Message-ID: <118433.c812934732@nixpkgs.nixlore.dev>
In-Reply-To: <118433@nixpkgs.nixlore.dev>
References: <118433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118433#issuecomment-812934732
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118433` at 8d0b81ca run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.aqualogic
- python39Packages.aqualogic

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/aqualogic/default.nix:21:5:
```
   |
21 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 118433` at 8d0b81ca run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.aqualogic
- python39Packages.aqualogic

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/aqualogic/default.nix:21:5:
```
   |
21 |     (fetchpatch {
   |     ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-vlc: 3.0.11115 -> 3.0.12118
Date: Tue, 04 May 2021 16:10:10 +0000
Message-ID: <121710.c832062662@nixpkgs.nixlore.dev>
In-Reply-To: <121710@nixpkgs.nixlore.dev>
References: <121710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121710#issuecomment-832062662
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121710` at 60d5f488 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- pympress
- python38Packages.python-vlc
- python39Packages.python-vlc

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/python-vlc/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 121710` at 60d5f488 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- pympress
- python38Packages.python-vlc
- python39Packages.python-vlc

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/python-vlc/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```

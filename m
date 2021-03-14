From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.labgrid: 0.3.1 -> 0.3.2
Date: Sun, 14 Mar 2021 07:32:40 +0000
Message-ID: <116288.c798851490@nixpkgs.nixlore.dev>
In-Reply-To: <116288@nixpkgs.nixlore.dev>
References: <116288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116288#issuecomment-798851490
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116288` at 0848ac46 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.labgrid <https://gist.github.com/16b1843f342bb3fc95111816176fb0e9>
- python39Packages.labgrid <https://gist.github.com/e145bbfb55a4870421cc530ee1ed60eb>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/labgrid/default.nix:35:5:
```
   |
35 |     ./0001-serialdriver-remove-pyserial-version-check.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 116288` at 0848ac46 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.labgrid <https://gist.github.com/72dec1bf33737b03cf5502b2b6d66ec9>
- python39Packages.labgrid <https://gist.github.com/8dd8803bd5d2a11a0e1922b290136ced>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/labgrid/default.nix:35:5:
```
   |
35 |     ./0001-serialdriver-remove-pyserial-version-check.patch
   |     ^
```

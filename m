From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyturbojpeg: 1.4.3 -> 1.5.0
Date: Thu, 29 Apr 2021 19:26:59 +0000
Message-ID: <121183.c829526574@nixpkgs.nixlore.dev>
In-Reply-To: <121183@nixpkgs.nixlore.dev>
References: <121183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121183#issuecomment-829526574
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121183` at 52ef63a1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.pyturbojpeg
- python39Packages.pyturbojpeg

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pyturbojpeg/default.nix:22:5:
```
   |
22 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 121183` at 52ef63a1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.pyturbojpeg
- python39Packages.pyturbojpeg

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pyturbojpeg/default.nix:22:5:
```
   |
22 |     (substituteAll {
   |     ^
```

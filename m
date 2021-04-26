From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ffmpeg-python: replace ffmpeg_3 with ffmpeg
Date: Mon, 26 Apr 2021 20:41:55 +0000
Message-ID: <120782.c827133475@nixpkgs.nixlore.dev>
In-Reply-To: <120782@nixpkgs.nixlore.dev>
References: <120782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120782#issuecomment-827133475
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120782` at 748e20cc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.ffmpeg-python
- python39Packages.ffmpeg-python
- r128gain

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/ffmpeg-python/default.nix:24:5:
```
   |
24 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 120782` at 748e20cc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.ffmpeg-python
- python39Packages.ffmpeg-python
- r128gain

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/ffmpeg-python/default.nix:24:5:
```
   |
24 |     (substituteAll {
   |     ^
```

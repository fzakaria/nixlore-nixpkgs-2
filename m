From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r128gain: replace ffmpeg_3 with ffmpeg
Date: Mon, 26 Apr 2021 20:38:46 +0000
Message-ID: <120783.c827131755@nixpkgs.nixlore.dev>
In-Reply-To: <120783@nixpkgs.nixlore.dev>
References: <120783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120783#issuecomment-827131755
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120783` at 2efafe69 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- r128gain

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/audio/r128gain/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 120783` at 2efafe69 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- r128gain

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/audio/r128gain/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```

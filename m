From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpuvis: init at 20210220
Date: Fri, 19 Feb 2021 20:34:18 +0000
Message-ID: <113718.c782327610@nixpkgs.nixlore.dev>
In-Reply-To: <113718@nixpkgs.nixlore.dev>
References: <113718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113718#issuecomment-782327610
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113718` at 9ad5c23f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gpuvis <https://gist.github.com/99250371969b3212fb9742d3e7c2f6ac>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/misc/gpuvis/default.nix:25:5:
```
   |
25 |     ./0001-meson-remove-python2.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 113718` at 9ad5c23f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gpuvis <https://gist.github.com/5aa723fdd5d3608d3a2b4de31ed0b1d1>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/misc/gpuvis/default.nix:25:5:
```
   |
25 |     ./0001-meson-remove-python2.patch
   |     ^
```

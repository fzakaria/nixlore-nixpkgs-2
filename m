From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.teslajsonpy: 0.11.0 -> 0.11.5
Date: Sun, 07 Feb 2021 09:32:03 +0000
Message-ID: <112275.c774642332@nixpkgs.nixlore.dev>
In-Reply-To: <112275@nixpkgs.nixlore.dev>
References: <112275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112275#issuecomment-774642332
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112275` at c695ad80 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python37Packages.teslajsonpy <https://gist.github.com/4458ac1a37663d7628fbc1330b2e6196>
- python38Packages.teslajsonpy <https://gist.github.com/b0443fe14ca7e81736ce46ba7af5af70>

  1 warning produced:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/teslajsonpy/default.nix:24:5:
```
   |
24 |     (fetchpatch {
   |     ^
```

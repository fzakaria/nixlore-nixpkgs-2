From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursera-dl: fix tests
Date: Sun, 01 Aug 2021 18:34:12 +0000
Message-ID: <132320.c890566801@nixpkgs.nixlore.dev>
In-Reply-To: <132320@nixpkgs.nixlore.dev>
References: <132320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132320#issuecomment-890566801
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132320` at 0e43bf2e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- coursera-dl

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/coursera-dl/default.nix:40:5:
```
   |
40 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 132320` at 0e43bf2e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- coursera-dl

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/coursera-dl/default.nix:40:5:
```
   |
40 |     (fetchpatch {
   |     ^
```

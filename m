From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromamba: 0.14.1 -> 0.15.0
Date: Tue, 24 Aug 2021 17:24:52 +0000
Message-ID: <135329.c904834389@nixpkgs.nixlore.dev>
In-Reply-To: <135329@nixpkgs.nixlore.dev>
References: <135329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135329#issuecomment-904834389
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135329` at d2ed5031 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- micromamba

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/micromamba/default.nix:16:7:
```
   |
16 |       (fetchpatch {
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/micromamba/default.nix:12:7:
```
   |
12 |       (fetchpatch {
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/micromamba/default.nix:20:7:
```
   |
20 |       (fetchpatch {
   |       ^
```

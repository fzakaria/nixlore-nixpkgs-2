From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 172 -> 175
Date: Fri, 14 May 2021 15:45:40 +0000
Message-ID: <123002.c841326977@nixpkgs.nixlore.dev>
In-Reply-To: <123002@nixpkgs.nixlore.dev>
References: <123002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123002#issuecomment-841326977
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123002` at 77b27f5a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- diffoscope

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/diffoscope/default.nix:29:5:
```
   |
29 |     ./ignore_links.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 123002` at 77b27f5a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- diffoscope

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/diffoscope/default.nix:29:5:
```
   |
29 |     ./ignore_links.patch
   |     ^
```

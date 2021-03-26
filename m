From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimx: adapt upstream
Date: Fri, 26 Mar 2021 00:25:49 +0000
Message-ID: <117632.c807810538@nixpkgs.nixlore.dev>
In-Reply-To: <117632@nixpkgs.nixlore.dev>
References: <117632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117632#issuecomment-807810538
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117632` at ebbf8bcb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gimx
- gimx-afterglow

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/games/gimx/default.nix:30:15:
```
   |
30 |   patches = [ ./env.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 117632` at ebbf8bcb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gimx
- gimx-afterglow

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/games/gimx/default.nix:30:15:
```
   |
30 |   patches = [ ./env.patch ];
   |               ^
```

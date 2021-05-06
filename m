From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.20.2 -> 0.20.3
Date: Thu, 06 May 2021 15:01:54 +0000
Message-ID: <121928.c833594320@nixpkgs.nixlore.dev>
In-Reply-To: <121928@nixpkgs.nixlore.dev>
References: <121928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121928#issuecomment-833594320
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121928` at 00872b6a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kitty

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/terminal-emulators/kitty/default.nix:67:5:
```
   |
67 |     ./fix-paths.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 121928` at 00872b6a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kitty

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/terminal-emulators/kitty/default.nix:67:5:
```
   |
67 |     ./fix-paths.patch
   |     ^
```

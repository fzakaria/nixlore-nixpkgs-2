From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: enable uresourced
Date: Sun, 21 Feb 2021 15:21:42 +0000
Message-ID: <113913.c782874755@nixpkgs.nixlore.dev>
In-Reply-To: <113913@nixpkgs.nixlore.dev>
References: <113913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113913#issuecomment-782874755
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113913` at b317da80 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- uresourced <https://gist.github.com/e6f443beea8b82f2394185d77af0db0e>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/uresourced/default.nix:24:4:
```
   |
24 |    ./0001-build-add-systemd-unit-dir-options.patch
   |    ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/uresourced/default.nix:25:4:
```
   |
25 |    ./fix-paths.patch
   |    ^
```
--------

Result of `nixpkgs-review pr 113913` at b317da80 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- uresourced <https://gist.github.com/88af54270ea7667b3ae7839642567074>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/uresourced/default.nix:24:4:
```
   |
24 |    ./0001-build-add-systemd-unit-dir-options.patch
   |    ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/uresourced/default.nix:25:4:
```
   |
25 |    ./fix-paths.patch
   |    ^
```

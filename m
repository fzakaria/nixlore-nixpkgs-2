From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: fix loading svg icons
Date: Sun, 26 Sep 2021 10:00:30 +0000
Message-ID: <139517.c927274783@nixpkgs.nixlore.dev>
In-Reply-To: <139517@nixpkgs.nixlore.dev>
References: <139517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139517#issuecomment-927274783
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139517` at 348419c2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ulauncher

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/ulauncher/default.nix:76:5:
```
   |
76 |     ./fix-extensions.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/ulauncher/default.nix:75:5:
```
   |
75 |     ./0001-Adjust-get_data_path-for-NixOS.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/ulauncher/default.nix:74:5:
```
   |
74 |     ./fix-path.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 139517` at 348419c2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ulauncher

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/ulauncher/default.nix:75:5:
```
   |
75 |     ./0001-Adjust-get_data_path-for-NixOS.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/ulauncher/default.nix:74:5:
```
   |
74 |     ./fix-path.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/ulauncher/default.nix:76:5:
```
   |
76 |     ./fix-extensions.patch
   |     ^
```

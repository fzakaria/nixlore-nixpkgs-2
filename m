From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.11.0 -> 5.12.1
Date: Sun, 22 Aug 2021 03:26:38 +0000
Message-ID: <135134.c903207651@nixpkgs.nixlore.dev>
In-Reply-To: <135134@nixpkgs.nixlore.dev>
References: <135134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135134#issuecomment-903207651
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135134` at b875e26f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ulauncher

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/ulauncher/default.nix:75:5:
```
   |
75 |     ./fix-extensions.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/ulauncher/default.nix:73:5:
```
   |
73 |     ./fix-path.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/ulauncher/default.nix:74:5:
```
   |
74 |     ./0001-Adjust-get_data_path-for-NixOS.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 135134` at b875e26f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ulauncher

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/ulauncher/default.nix:75:5:
```
   |
75 |     ./fix-extensions.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/ulauncher/default.nix:73:5:
```
   |
73 |     ./fix-path.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/ulauncher/default.nix:74:5:
```
   |
74 |     ./0001-Adjust-get_data_path-for-NixOS.patch
   |     ^
```

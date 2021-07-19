From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-shell-extensions: 40.2 -> 40.3
Date: Mon, 19 Jul 2021 08:47:46 +0000
Message-ID: <130609.c882367074@nixpkgs.nixlore.dev>
In-Reply-To: <130609@nixpkgs.nixlore.dev>
References: <130609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130609#issuecomment-882367074
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130609` at 92634e2a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gnome.gnome-shell-extensions
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/desktops/gnome/core/gnome-shell-extensions/default.nix:24:5:
```
   |
24 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 130609` at 92634e2a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gnome.gnome-shell-extensions
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/desktops/gnome/core/gnome-shell-extensions/default.nix:24:5:
```
   |
24 |     (substituteAll {
   |     ^
```

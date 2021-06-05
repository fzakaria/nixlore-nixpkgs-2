From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-software: 40.1 -> 40.2
Date: Sat, 05 Jun 2021 09:33:47 +0000
Message-ID: <125771.c855212808@nixpkgs.nixlore.dev>
In-Reply-To: <125771@nixpkgs.nixlore.dev>
References: <125771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125771#issuecomment-855212808
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125771` at 51f51088 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnome.gnome-software

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/desktops/gnome/core/gnome-software/default.nix:54:5:
```
   |
54 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 125771` at 51f51088 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnome.gnome-software

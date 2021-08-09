From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.arcmenu: 12 -> 14
Date: Mon, 09 Aug 2021 13:53:43 +0000
Message-ID: <133210.c895242250@nixpkgs.nixlore.dev>
In-Reply-To: <133210@nixpkgs.nixlore.dev>
References: <133210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133210#issuecomment-895242250
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133210` at 78348476 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnomeExtensions.arcmenu (gnomeExtensions.arc-menu)

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/desktops/gnome/extensions/arcmenu/default.nix:15:5:
```
   |
15 |     (substituteAll {
   |     ^
```

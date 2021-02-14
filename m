From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.arc-menu: 47 -> 5, rename to gnomeExtensions.arcmenu
Date: Sun, 14 Feb 2021 13:17:25 +0000
Message-ID: <113117.c778776746@nixpkgs.nixlore.dev>
In-Reply-To: <113117@nixpkgs.nixlore.dev>
References: <113117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113117#issuecomment-778776746
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113117` at e1fc0f5e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gnomeExtensions.arcmenu <https://gist.github.com/a9a2299a54775d35e6bddbcc37916746>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/extensions/arcmenu/default.nix:15:5:
```
   |
15 |     (substituteAll {
   |     ^
```

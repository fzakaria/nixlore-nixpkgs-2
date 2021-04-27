From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.19.3 -> 0.20.2
Date: Tue, 27 Apr 2021 22:26:38 +0000
Message-ID: <120943.c827975837@nixpkgs.nixlore.dev>
In-Reply-To: <120943@nixpkgs.nixlore.dev>
References: <120943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120943#issuecomment-827975837
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120943` at b9814b23 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kitty

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/terminal-emulators/kitty/default.nix:68:5:
```
   |
68 |     ./fix-paths.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 120943` at b9814b23 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kitty

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/terminal-emulators/kitty/default.nix:68:5:
```
   |
68 |     ./fix-paths.patch
   |     ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rset: init at 2.1
Date: Sun, 25 Apr 2021 13:12:19 +0000
Message-ID: <120595.c826322427@nixpkgs.nixlore.dev>
In-Reply-To: <120595@nixpkgs.nixlore.dev>
References: <120595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120595#issuecomment-826322427
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120595` at e17b57ad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rset

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/admin/rset/default.nix:12:15:
```
   |
12 |   patches = [ ./paths.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 120595` at e17b57ad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rset

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/admin/rset/default.nix:12:15:
```
   |
12 |   patches = [ ./paths.patch ];
   |               ^
```

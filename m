From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: 1.13.5 -> 1.13.6 + reformatting
Date: Tue, 23 Mar 2021 21:30:51 +0000
Message-ID: <117405.c805276602@nixpkgs.nixlore.dev>
In-Reply-To: <117405@nixpkgs.nixlore.dev>
References: <117405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117405#issuecomment-805276602
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117405` at 10350fb4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitea

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitea/default.nix:29:5:
```
   |
29 |     ./static-root-path.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 117405` at 10350fb4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitea

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitea/default.nix:29:5:
```
   |
29 |     ./static-root-path.patch
   |     ^
```

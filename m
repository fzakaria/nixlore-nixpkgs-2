From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remake: 4.1 -> 4.3
Date: Sat, 17 Apr 2021 19:17:48 +0000
Message-ID: <119737.c821873722@nixpkgs.nixlore.dev>
In-Reply-To: <119737@nixpkgs.nixlore.dev>
References: <119737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119737#issuecomment-821873722
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119737` at f354e226 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- remake

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/build-managers/remake/default.nix:31:5:
```
   |
31 |     ./glibc-2.27-glob.patch
   |     ^
```

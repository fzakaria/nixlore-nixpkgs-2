From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: 1.8.14 -> 1.8.15
Date: Sun, 14 Mar 2021 13:59:25 +0000
Message-ID: <116313.c798912679@nixpkgs.nixlore.dev>
In-Reply-To: <116313@nixpkgs.nixlore.dev>
References: <116313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116313#issuecomment-798912679
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116313` at c90a7850 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- msmtp <https://gist.github.com/e29b0cbabf6bf7b0ce6e913b1d279ecc>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/msmtp/default.nix:20:5:
```
   |
20 |     ./paths.patch
   |     ^
```

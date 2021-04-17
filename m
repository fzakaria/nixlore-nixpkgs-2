From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnix-hashes: fix tests, add me as maintainer
Date: Sat, 17 Apr 2021 21:28:01 +0000
Message-ID: <119749.c821890105@nixpkgs.nixlore.dev>
In-Reply-To: <119749@nixpkgs.nixlore.dev>
References: <119749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119749#issuecomment-821890105
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119749` at 5de0ca56 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rnix-hashes

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/nix/rnix-hashes/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 119749` at 2174552e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rnix-hashes

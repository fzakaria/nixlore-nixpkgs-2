From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numworks-epsilon: 15.3.2 -> 15.5.0
Date: Wed, 12 May 2021 20:44:03 +0000
Message-ID: <122760.c840084307@nixpkgs.nixlore.dev>
In-Reply-To: <122760@nixpkgs.nixlore.dev>
References: <122760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122760#issuecomment-840084307
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122760` at fa21cccb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- numworks-epsilon

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/science/math/numworks-epsilon/default.nix:41:5:
```
   |
41 |     ./0001-ion-linux-makerules.patch
   |     ^
```

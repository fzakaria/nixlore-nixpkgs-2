From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algol68g: init at 2.8.4
Date: Fri, 30 Jul 2021 06:56:50 +0000
Message-ID: <132024.c889674424@nixpkgs.nixlore.dev>
In-Reply-To: <132024@nixpkgs.nixlore.dev>
References: <132024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132024#issuecomment-889674424
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132024` at e2ec1754 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- algol68g

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/algol68g/default.nix:19:5:
```
   |
19 |     ./0001-plotutils-png-support.diff
   |     ^
```
--------

Result of `nixpkgs-review pr 132024` at 2833fb0e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- algol68g

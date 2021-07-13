From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 0.43.2 -> 0.44.0
Date: Tue, 13 Jul 2021 13:44:59 +0000
Message-ID: <130091.c879101508@nixpkgs.nixlore.dev>
In-Reply-To: <130091@nixpkgs.nixlore.dev>
References: <130091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130091#issuecomment-879101508
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130091` at 852af2e8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- buf

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/buf/default.nix:22:5:
```
   |
22 |     ./skip_test_requiring_network.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 130091` at 852af2e8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- buf

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/buf/default.nix:22:5:
```
   |
22 |     ./skip_test_requiring_network.patch
   |     ^
```

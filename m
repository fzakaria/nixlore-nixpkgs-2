From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 0.41.0 -> 0.43.2
Date: Sat, 19 Jun 2021 15:55:04 +0000
Message-ID: <127448.c864423840@nixpkgs.nixlore.dev>
In-Reply-To: <127448@nixpkgs.nixlore.dev>
References: <127448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127448#issuecomment-864423840
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127448` at a178aba8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 127448` at a178aba8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 0.40.0 -> 0.41.0
Date: Tue, 27 Apr 2021 17:56:20 +0000
Message-ID: <120887.c827799636@nixpkgs.nixlore.dev>
In-Reply-To: <120887@nixpkgs.nixlore.dev>
References: <120887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120887#issuecomment-827799636
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120887` at 42446364 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- buf

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/buf/default.nix:19:5:
```
   |
19 |     ./skip_test_requiring_network.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 120887` at 42446364 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- buf

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/buf/default.nix:19:5:
```
   |
19 |     ./skip_test_requiring_network.patch
   |     ^
```

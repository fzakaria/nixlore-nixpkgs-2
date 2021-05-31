From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_crow-translate:_2.8.1_=E2=86=92_2.8.4?=
Date: Mon, 31 May 2021 23:57:06 +0000
Message-ID: <125137.c851721141@nixpkgs.nixlore.dev>
In-Reply-To: <125137@nixpkgs.nixlore.dev>
References: <125137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125137#issuecomment-851721141
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125137` at d691ecca run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- crow-translate

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/crow-translate/default.nix:65:5:
```
   |
65 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 125137` at d691ecca run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- crow-translate

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howard-hinnant-date: unstable-2020-03-09 -> 3.0.1
Date: Sat, 28 Aug 2021 02:40:48 +0000
Message-ID: <135994.c907554755@nixpkgs.nixlore.dev>
In-Reply-To: <135994@nixpkgs.nixlore.dev>
References: <135994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135994#issuecomment-907554755
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135994` at 930259a9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- waybar

  1 package built successfully:

- howard-hinnant-date

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/howard-hinnant-date/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 135994` at 930259a9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- waybar

  1 package built successfully:

- howard-hinnant-date

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/howard-hinnant-date/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```

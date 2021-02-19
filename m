From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Fri, 19 Feb 2021 19:41:26 +0000
Message-ID: <113716.c782298682@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-782298682
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113716` at 9ef9c044 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- wifish <https://gist.github.com/da47aa7877dd6c4d62e551c196f8c5be>
- wpa_supplicant <https://gist.github.com/4271c469d9c157c45c95143dd2a3fd95>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/wpa_supplicant/default.nix:17:5:
```
   |
17 |     (fetchurl {
   |     ^
```
--------

Result of `nixpkgs-review pr 113716` at 9ef9c044 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- wifish <https://gist.github.com/0b42c8e9135a2a28e7e7d71e46d10622>
- wpa_supplicant <https://gist.github.com/1330a3dd0864a921ee358bcb71a0a9f8>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/wpa_supplicant/default.nix:17:5:
```
   |
17 |     (fetchurl {
   |     ^
```

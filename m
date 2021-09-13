From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.nototools: 0.2.13 -> 0.2.16
Date: Mon, 13 Sep 2021 13:17:41 +0000
Message-ID: <137650.c918181162@nixpkgs.nixlore.dev>
In-Reply-To: <137650@nixpkgs.nixlore.dev>
References: <137650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137650#issuecomment-918181162
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137650` at a6f6daa8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- noto-fonts-emoji

  2 packages built successfully:

- python38Packages.nototools
- python39Packages.nototools

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/fonts/noto-fonts/tools.nix:73:3:
```
   |
73 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 137650` at a6f6daa8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- noto-fonts-emoji

  3 packages built successfully:

- python38Packages.nototools
- python39Packages.nototools
- twitter-color-emoji

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/fonts/noto-fonts/tools.nix:73:3:
```
   |
73 |   meta = {
   |   ^
```

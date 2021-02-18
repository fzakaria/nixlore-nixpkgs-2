From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.breathe: 4.26.1 -> 4.27.0
Date: Thu, 18 Feb 2021 01:10:44 +0000
Message-ID: <113537.c780963431@nixpkgs.nixlore.dev>
In-Reply-To: <113537@nixpkgs.nixlore.dev>
References: <113537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113537#issuecomment-780963431
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113537` at 3c78b4ca run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.breathe <https://gist.github.com/f91ff954caff1d77f6456578702619fc>
- python38Packages.breathe <https://gist.github.com/ef099267d656525b13476a57a219f7dd>
- python39Packages.breathe <https://gist.github.com/a50ba850fd8b0c556552ea66fa145039>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/breathe/default.nix:17:3:
```
   |
17 |   meta = {
   |   ^
```

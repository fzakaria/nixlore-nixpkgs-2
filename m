From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioridwell: init at 0.2.0
Date: Wed, 13 Oct 2021 22:16:58 +0000
Message-ID: <141573.c942761860@nixpkgs.nixlore.dev>
In-Reply-To: <141573@nixpkgs.nixlore.dev>
References: <141573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141573#issuecomment-942761860
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141573` at a1156ceb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.aioridwell
- python38Packages.titlecase
- python39Packages.aioridwell
- python39Packages.titlecase

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/titlecase/default.nix:43:5:
```
   |
43 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 141573` at a1156ceb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.aioridwell
- python38Packages.titlecase
- python39Packages.aioridwell
- python39Packages.titlecase

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/titlecase/default.nix:43:5:
```
   |
43 |     maintainers = with maintainers; [ ];
   |     ^
```

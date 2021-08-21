From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.whitenoise: 5.2.0 -> 5.3.0
Date: Sat, 21 Aug 2021 17:46:25 +0000
Message-ID: <135039.c903151552@nixpkgs.nixlore.dev>
In-Reply-To: <135039@nixpkgs.nixlore.dev>
References: <135039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135039#issuecomment-903151552
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135039` at ec60c5a8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- paperless-ng
- python38Packages.carbon
- python38Packages.flask-common
- python38Packages.graphite-web
- python38Packages.whisper
- python38Packages.whitenoise
- python39Packages.carbon
- python39Packages.flask-common
- python39Packages.graphite-web
- python39Packages.whisper
- python39Packages.whitenoise

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/whitenoise/default.nix:49:5:
```
   |
49 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 135039` at ec60c5a8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- paperless-ng
- python38Packages.carbon
- python38Packages.flask-common
- python38Packages.graphite-web
- python38Packages.whisper
- python38Packages.whitenoise
- python39Packages.carbon
- python39Packages.flask-common
- python39Packages.graphite-web
- python39Packages.whisper
- python39Packages.whitenoise

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/whitenoise/default.nix:49:5:
```
   |
49 |     maintainers = with maintainers; [ ];
   |     ^
```
